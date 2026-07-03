import 'package:isar/isar.dart';

import '../models/past_paper.dart';
import '../models/question.dart';
import '../models/quiz.dart';
import '../models/quiz_question.dart';
import '../models/subject.dart';
import '../models/topic.dart';
import '../models/user.dart';

/// Canned content + credentials so the app is fully explorable while the
/// real backend is unavailable. `AuthRepository.login` intercepts these
/// exact credentials before making a network call; `ApiClient` intercepts
/// the demo token sentinel for the endpoints that are always server-driven
/// (adaptive practice, teacher dashboard) since those have no offline
/// cache to fall back on otherwise.
class DemoData {
  DemoData._();

  static const String password = 'demo1234';
  static const String studentEmail = 'demo.student@prepa.rw';
  static const String teacherEmail = 'demo.teacher@prepa.rw';
  static const String token = 'demo-token';

  static const _studentUser = User(
    id: 'demo-student-you',
    name: 'Aline Uwase',
    email: studentEmail,
    role: UserRole.student,
    level: 'S3',
    schoolName: 'GS Kigali',
  );

  static const _teacherUser = User(
    id: 'demo-teacher-you',
    name: 'Mr. Jean Bosco',
    email: teacherEmail,
    role: UserRole.teacher,
    schoolName: 'GS Kigali',
  );

  /// Returns the matching demo user for these credentials, or null if they
  /// don't match either demo account (callers fall through to the real API).
  static User? userFor({required String email, required String password}) {
    if (password != DemoData.password) return null;
    if (email == studentEmail) return _studentUser;
    if (email == teacherEmail) return _teacherUser;
    return null;
  }

  static final List<Topic> _topics = [
    Topic()
      ..serverId = 'demo-math-algebra'
      ..subjectServerId = 'demo-math'
      ..name = 'Algebra Basics'
      ..order = 1,
    Topic()
      ..serverId = 'demo-math-geometry'
      ..subjectServerId = 'demo-math'
      ..name = 'Geometry'
      ..order = 2,
    Topic()
      ..serverId = 'demo-math-statistics'
      ..subjectServerId = 'demo-math'
      ..name = 'Statistics & Probability'
      ..order = 3,
    Topic()
      ..serverId = 'demo-bio-cell'
      ..subjectServerId = 'demo-biology'
      ..name = 'Cell Biology'
      ..order = 1,
    Topic()
      ..serverId = 'demo-bio-genetics'
      ..subjectServerId = 'demo-biology'
      ..name = 'Genetics'
      ..order = 2,
    Topic()
      ..serverId = 'demo-bio-body'
      ..subjectServerId = 'demo-biology'
      ..name = 'Human Body Systems'
      ..order = 3,
    Topic()
      ..serverId = 'demo-chem-atoms'
      ..subjectServerId = 'demo-chem'
      ..name = 'Atomic Structure'
      ..order = 1,
    Topic()
      ..serverId = 'demo-chem-reactions'
      ..subjectServerId = 'demo-chem'
      ..name = 'Chemical Reactions'
      ..order = 2,
  ];

  /// Writes a small REB-aligned Mathematics + Biology + Chemistry
  /// curriculum directly into Isar, bypassing `/sync/pull` entirely.
  static Future<void> seedContent(Isar isar) async {
    final subjects = [
      Subject()
        ..serverId = 'demo-math'
        ..name = 'Mathematics'
        ..level = 'O-Level'
        ..description = 'REB O-Level Mathematics curriculum.',
      Subject()
        ..serverId = 'demo-biology'
        ..name = 'Biology'
        ..level = 'O-Level'
        ..description = 'REB O-Level Biology curriculum.',
      Subject()
        ..serverId = 'demo-chem'
        ..name = 'Chemistry'
        ..level = 'O-Level'
        ..description = 'REB O-Level Chemistry curriculum.',
    ];

    final questions = _demoQuestions();

    // One practice quiz per subject, linking every question from that
    // subject's topics — QuizScreen shuffles the order on each attempt.
    final quizzes = <Quiz>[];
    final quizQuestions = <QuizQuestion>[];
    for (final subject in subjects) {
      final topicIds = _topics
          .where((t) => t.subjectServerId == subject.serverId)
          .map((t) => t.serverId)
          .toSet();
      final subjectQuestions = questions
          .where((q) => topicIds.contains(q.topicServerId))
          .toList();

      quizzes.add(
        Quiz()
          ..serverId = 'demo-quiz-${subject.serverId}'
          ..subjectServerId = subject.serverId
          ..title = '${subject.name} Practice Quiz'
          ..type = 'practice'
          ..createdAt = DateTime.now(),
      );

      for (final (index, question) in subjectQuestions.indexed) {
        quizQuestions.add(
          QuizQuestion()
            ..serverId = 'demo-qq-${subject.serverId}-$index'
            ..quizServerId = 'demo-quiz-${subject.serverId}'
            ..questionServerId = question.serverId
            ..order = index,
        );
      }
    }

    // No real file to link to in demo mode — `fileUrl` stays null and the
    // Past Papers list shows these as browsable-but-unavailable-to-view,
    // same as a paper the backend hasn't uploaded a scan for yet.
    final pastPapers = <PastPaper>[
      for (final subject in subjects) ...[
        PastPaper()
          ..serverId = 'demo-paper-${subject.serverId}-2024'
          ..subjectServerId = subject.serverId
          ..title = '${subject.name} National Exam'
          ..year = 2024,
        PastPaper()
          ..serverId = 'demo-paper-${subject.serverId}-2023'
          ..subjectServerId = subject.serverId
          ..title = '${subject.name} National Exam'
          ..year = 2023,
      ],
    ];

    await isar.writeTxn(() async {
      await isar.subjects.putAll(subjects);
      await isar.topics.putAll(_topics);
      await isar.questions.putAll(questions);
      await isar.quizs.putAll(quizzes);
      await isar.quizQuestions.putAll(quizQuestions);
      await isar.pastPapers.putAll(pastPapers);
    });
  }

  static List<Question> _demoQuestions() => [
    // ---- Mathematics: Algebra Basics ----
    Question()
      ..serverId = 'demo-q1'
      ..topicServerId = 'demo-math-algebra'
      ..text = 'Solve for x: 2x + 3 = 11'
      ..options = const ['2', '3', '4', '5']
      ..correctAnswer = '4'
      ..explanation = 'Subtract 3 then divide by 2: 2x = 8, so x = 4.'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q2'
      ..topicServerId = 'demo-math-algebra'
      ..text = 'Simplify: 3(x + 2) - x'
      ..options = const ['2x + 6', '3x + 6', '2x + 2', '4x + 2']
      ..correctAnswer = '2x + 6'
      ..explanation = 'Distribute: 3x + 6 - x = 2x + 6.'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q3'
      ..topicServerId = 'demo-math-algebra'
      ..text = 'What is the value of x² when x = -3?'
      ..options = const ['-9', '9', '-6', '6']
      ..correctAnswer = '9'
      ..explanation = '(-3)² = -3 × -3 = 9.'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q13'
      ..topicServerId = 'demo-math-algebra'
      ..text = 'Solve for y: 5y - 4 = 16'
      ..options = const ['2', '4', '5', '20']
      ..correctAnswer = '4'
      ..explanation = '5y = 20, so y = 4.'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q14'
      ..topicServerId = 'demo-math-algebra'
      ..text = 'Factorise: x² - 9'
      ..options = const [
        '(x - 3)(x + 3)',
        '(x - 9)(x + 1)',
        '(x - 3)²',
        '(x + 9)(x - 1)',
      ]
      ..correctAnswer = '(x - 3)(x + 3)'
      ..explanation = 'Difference of two squares: a² - b² = (a-b)(a+b).'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q15'
      ..topicServerId = 'demo-math-algebra'
      ..text = 'If 3x = 21, what is the value of 2x?'
      ..options = const ['7', '14', '21', '42']
      ..correctAnswer = '14'
      ..explanation = 'x = 7, so 2x = 14.'
      ..difficulty = 'easy',

    // ---- Mathematics: Geometry ----
    Question()
      ..serverId = 'demo-q4'
      ..topicServerId = 'demo-math-geometry'
      ..text = 'How many degrees are in the interior angles of a triangle?'
      ..options = const ['90', '180', '270', '360']
      ..correctAnswer = '180'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q5'
      ..topicServerId = 'demo-math-geometry'
      ..text = 'What is the area of a rectangle with length 8cm and width 5cm?'
      ..options = const ['13 cm²', '40 cm²', '26 cm²', '45 cm²']
      ..correctAnswer = '40 cm²'
      ..explanation = 'Area = length × width = 8 × 5 = 40 cm².'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q6'
      ..topicServerId = 'demo-math-geometry'
      ..text =
          'A circle has a radius of 7cm. What is its circumference? '
          '(use π ≈ 22/7)'
      ..options = const ['22 cm', '44 cm', '49 cm', '154 cm']
      ..correctAnswer = '44 cm'
      ..explanation = 'C = 2πr = 2 × 22/7 × 7 = 44 cm.'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q16'
      ..topicServerId = 'demo-math-geometry'
      ..text = 'What is the sum of the interior angles of a quadrilateral?'
      ..options = const ['180', '270', '360', '540']
      ..correctAnswer = '360'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q17'
      ..topicServerId = 'demo-math-geometry'
      ..text =
          'A right-angled triangle has legs of 3cm and 4cm. What is the '
          'length of the hypotenuse?'
      ..options = const ['5 cm', '6 cm', '7 cm', '12 cm']
      ..correctAnswer = '5 cm'
      ..explanation = "Pythagoras' theorem: √(3² + 4²) = √25 = 5 cm."
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q18'
      ..topicServerId = 'demo-math-geometry'
      ..text = 'What is the volume of a cube with side length 4cm?'
      ..options = const ['16 cm³', '32 cm³', '48 cm³', '64 cm³']
      ..correctAnswer = '64 cm³'
      ..explanation = 'Volume = side³ = 4³ = 64 cm³.'
      ..difficulty = 'medium',

    // ---- Mathematics: Statistics & Probability ----
    Question()
      ..serverId = 'demo-q19'
      ..topicServerId = 'demo-math-statistics'
      ..text = 'What is the mean of 2, 4, 6, 8, 10?'
      ..options = const ['5', '6', '7', '8']
      ..correctAnswer = '6'
      ..explanation = 'Sum = 30, divided by 5 values = 6.'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q20'
      ..topicServerId = 'demo-math-statistics'
      ..text =
          'A fair coin is tossed once. What is the probability of getting heads?'
      ..options = const ['0', '1/4', '1/2', '1']
      ..correctAnswer = '1/2'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q21'
      ..topicServerId = 'demo-math-statistics'
      ..text = 'What is the mode of the data set: 3, 5, 5, 7, 9?'
      ..options = const ['3', '5', '7', '9']
      ..correctAnswer = '5'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q22'
      ..topicServerId = 'demo-math-statistics'
      ..text =
          'A die is rolled once. What is the probability of rolling a number greater than 4?'
      ..options = const ['1/6', '1/3', '1/2', '2/3']
      ..correctAnswer = '1/3'
      ..explanation = 'Numbers 5 and 6 qualify: 2 out of 6 = 1/3.'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q23'
      ..topicServerId = 'demo-math-statistics'
      ..text = 'What is the median of: 12, 7, 15, 9, 11?'
      ..options = const ['7', '9', '11', '12']
      ..correctAnswer = '11'
      ..explanation = 'Sorted: 7, 9, 11, 12, 15 — the middle value is 11.'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q24'
      ..topicServerId = 'demo-math-statistics'
      ..text = 'What is the range of the data set: 4, 8, 15, 16, 23, 42?'
      ..options = const ['38', '39', '40', '42']
      ..correctAnswer = '38'
      ..explanation = 'Range = max - min = 42 - 4 = 38.'
      ..difficulty = 'medium',

    // ---- Biology: Cell Biology ----
    Question()
      ..serverId = 'demo-q7'
      ..topicServerId = 'demo-bio-cell'
      ..text = 'Which organelle is known as the powerhouse of the cell?'
      ..options = const [
        'Nucleus',
        'Mitochondria',
        'Ribosome',
        'Golgi apparatus',
      ]
      ..correctAnswer = 'Mitochondria'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q8'
      ..topicServerId = 'demo-bio-cell'
      ..text = 'What is the basic unit of life?'
      ..options = const ['Tissue', 'Organ', 'Cell', 'Organism']
      ..correctAnswer = 'Cell'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q9'
      ..topicServerId = 'demo-bio-cell'
      ..text = 'Which structure controls what enters and leaves a cell?'
      ..options = const ['Cell wall', 'Cell membrane', 'Nucleus', 'Cytoplasm']
      ..correctAnswer = 'Cell membrane'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q25'
      ..topicServerId = 'demo-bio-cell'
      ..text = "Which structure contains the cell's genetic material?"
      ..options = const ['Ribosome', 'Nucleus', 'Vacuole', 'Cytoplasm']
      ..correctAnswer = 'Nucleus'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q26'
      ..topicServerId = 'demo-bio-cell'
      ..text = 'Which of these is found in plant cells but not animal cells?'
      ..options = const [
        'Nucleus',
        'Cell membrane',
        'Cell wall',
        'Mitochondria',
      ]
      ..correctAnswer = 'Cell wall'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q27'
      ..topicServerId = 'demo-bio-cell'
      ..text = 'What process do plant cells use to make their own food?'
      ..options = const [
        'Respiration',
        'Photosynthesis',
        'Digestion',
        'Excretion',
      ]
      ..correctAnswer = 'Photosynthesis'
      ..difficulty = 'easy',

    // ---- Biology: Genetics ----
    Question()
      ..serverId = 'demo-q10'
      ..topicServerId = 'demo-bio-genetics'
      ..text = 'What molecule carries genetic information in most organisms?'
      ..options = const ['RNA', 'DNA', 'Protein', 'Lipid']
      ..correctAnswer = 'DNA'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q11'
      ..topicServerId = 'demo-bio-genetics'
      ..text = "An organism's observable characteristics are called its"
      ..options = const ['Genotype', 'Phenotype', 'Allele', 'Genome']
      ..correctAnswer = 'Phenotype'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q12'
      ..topicServerId = 'demo-bio-genetics'
      ..text =
          'If both parents are heterozygous (Aa) for a trait, what '
          'fraction of offspring are expected to be homozygous '
          'recessive (aa)?'
      ..options = const ['1/4', '1/2', '3/4', '0']
      ..correctAnswer = '1/4'
      ..explanation = 'Punnett square: AA, Aa, Aa, aa — 1 of 4 is aa.'
      ..difficulty = 'hard',
    Question()
      ..serverId = 'demo-q28'
      ..topicServerId = 'demo-bio-genetics'
      ..text = 'A section of DNA that codes for a specific trait is called a'
      ..options = const ['Chromosome', 'Gene', 'Allele', 'Genome']
      ..correctAnswer = 'Gene'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q29'
      ..topicServerId = 'demo-bio-genetics'
      ..text = 'How many chromosomes are found in a normal human body cell?'
      ..options = const ['23', '44', '46', '48']
      ..correctAnswer = '46'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q30'
      ..topicServerId = 'demo-bio-genetics'
      ..text =
          'In pea plants, tall (T) is dominant over short (t). What is '
          'the phenotype of a Tt plant?'
      ..options = const ['Short', 'Tall', 'Half tall, half short', 'Neither']
      ..correctAnswer = 'Tall'
      ..explanation = 'T is dominant, so Tt shows the tall phenotype.'
      ..difficulty = 'medium',

    // ---- Biology: Human Body Systems ----
    Question()
      ..serverId = 'demo-q31'
      ..topicServerId = 'demo-bio-body'
      ..text = 'Which organ pumps blood around the body?'
      ..options = const ['Lungs', 'Liver', 'Heart', 'Kidney']
      ..correctAnswer = 'Heart'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q32'
      ..topicServerId = 'demo-bio-body'
      ..text = 'Which system is responsible for breaking down food?'
      ..options = const [
        'Respiratory system',
        'Digestive system',
        'Nervous system',
        'Skeletal system',
      ]
      ..correctAnswer = 'Digestive system'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q33'
      ..topicServerId = 'demo-bio-body'
      ..text =
          'Which organs are primarily responsible for filtering waste from the blood?'
      ..options = const ['Lungs', 'Kidneys', 'Stomach', 'Skin']
      ..correctAnswer = 'Kidneys'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q34'
      ..topicServerId = 'demo-bio-body'
      ..text = 'Which blood cells are responsible for carrying oxygen?'
      ..options = const [
        'White blood cells',
        'Red blood cells',
        'Platelets',
        'Plasma',
      ]
      ..correctAnswer = 'Red blood cells'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q35'
      ..topicServerId = 'demo-bio-body'
      ..text = 'Which part of the brain controls balance and coordination?'
      ..options = const [
        'Cerebrum',
        'Cerebellum',
        'Medulla oblongata',
        'Spinal cord',
      ]
      ..correctAnswer = 'Cerebellum'
      ..difficulty = 'hard',
    Question()
      ..serverId = 'demo-q36'
      ..topicServerId = 'demo-bio-body'
      ..text = 'What is the main function of the lungs?'
      ..options = const [
        'Digest food',
        'Pump blood',
        'Exchange gases',
        'Filter waste',
      ]
      ..correctAnswer = 'Exchange gases'
      ..difficulty = 'easy',

    // ---- Chemistry: Atomic Structure ----
    Question()
      ..serverId = 'demo-q37'
      ..topicServerId = 'demo-chem-atoms'
      ..text = 'What particle has a negative charge?'
      ..options = const ['Proton', 'Neutron', 'Electron', 'Nucleus']
      ..correctAnswer = 'Electron'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q38'
      ..topicServerId = 'demo-chem-atoms'
      ..text = 'Where are protons and neutrons located in an atom?'
      ..options = const [
        'Electron shell',
        'Nucleus',
        'Outer orbit',
        'Valence shell',
      ]
      ..correctAnswer = 'Nucleus'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q39'
      ..topicServerId = 'demo-chem-atoms'
      ..text = 'What is the atomic number of an element equal to?'
      ..options = const [
        'Number of neutrons',
        'Number of protons',
        'Number of electrons and neutrons',
        'Mass number',
      ]
      ..correctAnswer = 'Number of protons'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q40'
      ..topicServerId = 'demo-chem-atoms'
      ..text =
          'Isotopes of an element have the same number of protons but different numbers of'
      ..options = const ['Electrons', 'Neutrons', 'Protons', 'Ions']
      ..correctAnswer = 'Neutrons'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q41'
      ..topicServerId = 'demo-chem-atoms'
      ..text = 'What is the charge of a neutron?'
      ..options = const ['Positive', 'Negative', 'Neutral', 'Variable']
      ..correctAnswer = 'Neutral'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q42'
      ..topicServerId = 'demo-chem-atoms'
      ..text = 'An atom that has lost or gained electrons is called a(n)'
      ..options = const ['Isotope', 'Ion', 'Molecule', 'Compound']
      ..correctAnswer = 'Ion'
      ..difficulty = 'medium',

    // ---- Chemistry: Chemical Reactions ----
    Question()
      ..serverId = 'demo-q43'
      ..topicServerId = 'demo-chem-reactions'
      ..text =
          'In a chemical reaction, the substances you start with are called'
      ..options = const ['Products', 'Reactants', 'Catalysts', 'Solvents']
      ..correctAnswer = 'Reactants'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q44'
      ..topicServerId = 'demo-chem-reactions'
      ..text = 'What type of reaction releases heat to the surroundings?'
      ..options = const ['Endothermic', 'Exothermic', 'Neutral', 'Catalytic']
      ..correctAnswer = 'Exothermic'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q45'
      ..topicServerId = 'demo-chem-reactions'
      ..text = 'What is the chemical formula for water?'
      ..options = const ['CO2', 'H2O', 'O2', 'NaCl']
      ..correctAnswer = 'H2O'
      ..difficulty = 'easy',
    Question()
      ..serverId = 'demo-q46'
      ..topicServerId = 'demo-chem-reactions'
      ..text =
          'A substance that speeds up a reaction without being used up is called a'
      ..options = const ['Reactant', 'Product', 'Catalyst', 'Solvent']
      ..correctAnswer = 'Catalyst'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q47'
      ..topicServerId = 'demo-chem-reactions'
      ..text = 'What gas is produced when a metal reacts with an acid?'
      ..options = const ['Oxygen', 'Carbon dioxide', 'Hydrogen', 'Nitrogen']
      ..correctAnswer = 'Hydrogen'
      ..difficulty = 'medium',
    Question()
      ..serverId = 'demo-q48'
      ..topicServerId = 'demo-chem-reactions'
      ..text =
          'According to the Law of Conservation of Mass, mass in a chemical reaction is'
      ..options = const ['Created', 'Destroyed', 'Conserved', 'Doubled']
      ..correctAnswer = 'Conserved'
      ..difficulty = 'easy',
  ];

  /// Mirrors the `/quizzes/adaptive` response shape so
  /// `AdaptiveRepository.requestAdaptiveQuiz` needs no demo-specific code
  /// path — it just parses this like a real API response. Questions are
  /// shuffled before sampling, so repeated requests surface a different
  /// random subset rather than always the first N.
  static Map<String, dynamic> adaptiveQuiz({
    String? subjectId,
    int? questionCount,
  }) {
    final topicIds = subjectId == null
        ? null
        : _topics
              .where((t) => t.subjectServerId == subjectId)
              .map((t) => t.serverId)
              .toSet();

    final pool =
        _demoQuestions()
            .where(
              (q) => topicIds == null || topicIds.contains(q.topicServerId),
            )
            .toList()
          ..shuffle();
    final picked = pool.take(questionCount ?? 5).toList();

    return {
      'quiz': {
        'id': 'demo-adaptive-${DateTime.now().millisecondsSinceEpoch}',
        'subject_id': subjectId,
        'title': 'Adaptive Practice',
        'type': 'adaptive',
        'created_at': DateTime.now().toIso8601String(),
      },
      'questions': [
        for (final q in picked)
          {
            'id': q.serverId,
            'topic_id': q.topicServerId,
            'text': q.text,
            'options': q.options,
            'correct_answer': q.correctAnswer,
            'explanation': q.explanation,
            'difficulty': q.difficulty,
          },
      ],
    };
  }

  static List<Map<String, dynamic>> dashboardStudents({String? level}) => [
    {
      'id': 'demo-roster-1',
      'name': 'Aline Uwase',
      'level': 'S3',
      'school_name': 'GS Kigali',
      'mastery': 0.42,
    },
    {
      'id': 'demo-roster-2',
      'name': 'Eric Niyonzima',
      'level': 'S3',
      'school_name': 'GS Kigali',
      'mastery': 0.78,
    },
    {
      'id': 'demo-roster-3',
      'name': 'Divine Mukamana',
      'level': 'S3',
      'school_name': 'GS Kigali',
      'mastery': 0.61,
    },
  ];

  static Map<String, dynamic> dashboardStudentDetail(String id) => {
    'id': id,
    'mastery': 0.42,
    'quizzes_taken': 7,
    'weak_topics': [
      {'topic_name': 'Algebra Basics', 'mastery': 0.3},
      {'topic_name': 'Genetics', 'mastery': 0.35},
    ],
  };

  static List<Map<String, dynamic>> dashboardGaps({String? subjectId}) {
    final all = [
      {
        'topic_name': 'Algebra Basics',
        'struggling_count': 6,
        'subject_id': 'demo-math',
      },
      {
        'topic_name': 'Genetics',
        'struggling_count': 4,
        'subject_id': 'demo-biology',
      },
      {
        'topic_name': 'Geometry',
        'struggling_count': 2,
        'subject_id': 'demo-math',
      },
      {
        'topic_name': 'Chemical Reactions',
        'struggling_count': 3,
        'subject_id': 'demo-chem',
      },
    ];
    if (subjectId == null) return all;
    return all.where((g) => g['subject_id'] == subjectId).toList();
  }
}
