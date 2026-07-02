allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// isar_flutter_libs (last published 2023) predates AGP's namespace
// requirement (AGP 8+) and has no `namespace` in its build.gradle, which
// fails configuration outright. Back-fill it here from the plugin's own
// AndroidManifest.xml `package` attribute rather than patching the
// (immutable, pub-cache-vendored) dependency itself. Must be registered
// before `evaluationDependsOn(":app")` below forces early evaluation of
// this subproject, or `afterEvaluate` throws "already evaluated".
subprojects {
    afterEvaluate {
        val androidExtension = extensions.findByName("android") ?: return@afterEvaluate
        val currentNamespace = androidExtension.withGroovyBuilder { getProperty("namespace") }
        if (currentNamespace != null) return@afterEvaluate

        val manifestFile = file("src/main/AndroidManifest.xml")
        if (!manifestFile.exists()) return@afterEvaluate
        val packageName = Regex("package=\"([^\"]+)\"")
            .find(manifestFile.readText())
            ?.groupValues
            ?.get(1)
            ?: return@afterEvaluate

        androidExtension.withGroovyBuilder { setProperty("namespace", packageName) }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
