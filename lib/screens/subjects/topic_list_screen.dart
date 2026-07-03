import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/past_paper.dart';
import '../../models/question.dart';
import '../../models/quiz.dart';
import '../../models/subject.dart';
import '../../models/topic.dart';
import '../../providers/content_providers.dart';
import '../../providers/core_providers.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gold_cta_button.dart';
import '../exam/exam_simulation_screen.dart';
import '../quiz/quiz_screen.dart';
import 'question_list_screen.dart';

/// How many questions a random practice round offers to pick from. `null`
/// means "all available questions for this topic".
const List<int?> _practiceCounts = [2, 5, 10, 20, null];

/// How many questions an exam simulation offers to pick from, and the
/// per-question time budget used to size the countdown.
const List<int?> _examCounts = [10, 20, 30, null];
const Duration _examTimePerQuestion = Duration(seconds: 60);

class TopicListScreen extends ConsumerWidget {
  final Subject subject;

  const TopicListScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topicsAsync = ref.watch(topicsProvider(subject.serverId));
    final quizzesAsync = ref.watch(quizzesProvider(subject.serverId));
    final pastPapersAsync = ref.watch(pastPapersProvider(subject.serverId));

    return Scaffold(
      appBar: AppBar(title: Text(subject.name)),
      body: topicsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (topics) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _ExamSimulationCta(subject: subject),
              const SizedBox(height: 20),
              pastPapersAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
                data: (papers) => _PastPapersSection(papers: papers),
              ),
              quizzesAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
                data: (quizzes) => _QuizzesSection(quizzes: quizzes),
              ),
              Text(
                'Topics',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              if (topics.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'No topics available for this subject yet.',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
              for (final topic in topics) _TopicTile(topic: topic),
            ],
          );
        },
      ),
    );
  }
}

/// Flagship entry point for a timed, no-immediate-feedback mock exam drawn
/// from the subject's whole question bank (see
/// `ContentRepository.questionsForSubject` for why it isn't scoped to one
/// specific past paper).
class _ExamSimulationCta extends ConsumerWidget {
  final Subject subject;

  const _ExamSimulationCta({required this.subject});

  Future<void> _start(BuildContext context, WidgetRef ref) async {
    final choice = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (_) => _ExamSetupSheet(subjectName: subject.name),
    );
    if (!context.mounted || choice == null) return;

    final pool = await ref.read(
      subjectQuestionsProvider(subject.serverId).future,
    );
    if (!context.mounted) return;
    if (pool.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No questions available yet.')),
      );
      return;
    }

    final shuffled = List<Question>.of(pool)..shuffle();
    final selected = choice == -1 ? shuffled : shuffled.take(choice).toList();
    final duration = _examTimePerQuestion * selected.length;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ExamSimulationScreen(
          subjectName: subject.name,
          questions: selected,
          duration: duration,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.zero,
      ),
      child: Row(
        children: [
          const Icon(Icons.timer_outlined, color: Colors.white, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Exam Simulation',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Timed practice — answers revealed at the end, like the '
                  'real exam.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GoldCtaButton(label: 'Start', onPressed: () => _start(context, ref)),
        ],
      ),
    );
  }
}

class _ExamSetupSheet extends StatelessWidget {
  final String subjectName;

  const _ExamSetupSheet({required this.subjectName});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Exam Simulation: $subjectName',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            const Text(
              'How many questions?',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            for (final count in _examCounts)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.timer_outlined,
                  color: AppColors.primaryBlue,
                ),
                title: Text(
                  count == null ? 'All questions' : '$count questions',
                ),
                subtitle: Text(
                  count == null
                      ? 'Time scales with however many are available'
                      : '~${(count * _examTimePerQuestion.inMinutes)} minutes',
                ),
                onTap: () => Navigator.of(context).pop(count ?? -1),
              ),
          ],
        ),
      ),
    );
  }
}

class _PastPapersSection extends StatelessWidget {
  final List<PastPaper> papers;

  const _PastPapersSection({required this.papers});

  Future<void> _open(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null ||
        !await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Couldn't open this paper.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (papers.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Past Papers',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          for (final paper in papers)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(
                  Icons.description_outlined,
                  color: AppColors.primaryBlue,
                ),
                title: Text(paper.title),
                subtitle: paper.year != null ? Text('${paper.year}') : null,
                trailing: paper.fileUrl == null
                    ? const Text(
                        'Not available',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                      )
                    : IconButton(
                        icon: const Icon(Icons.open_in_new),
                        tooltip: 'View paper',
                        onPressed: () => _open(context, paper.fileUrl!),
                      ),
              ),
            ),
        ],
      ),
    );
  }
}

class _QuizzesSection extends StatelessWidget {
  final List<Quiz> quizzes;

  const _QuizzesSection({required this.quizzes});

  @override
  Widget build(BuildContext context) {
    if (quizzes.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quizzes',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          for (final quiz in quizzes)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.quiz_outlined, color: AppColors.gold),
                title: Text(quiz.title),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => QuizScreen(quiz: quiz)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TopicTile extends ConsumerWidget {
  final Topic topic;

  const _TopicTile({required this.topic});

  Future<void> _startPractice(BuildContext context, WidgetRef ref) async {
    // Sheet resolves to: null (dismissed without choosing), -1 ("All
    // questions"), or a positive count.
    final choice = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (_) => _PracticeCountSheet(topicName: topic.name),
    );
    if (!context.mounted || choice == null) return;

    final pool = await ref
        .read(contentRepositoryProvider)
        .watchQuestions(topic.serverId)
        .first;
    if (!context.mounted) return;
    if (pool.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No questions available yet.')),
      );
      return;
    }

    final shuffled = List<Question>.of(pool)..shuffle();
    final selected = choice == -1 ? shuffled : shuffled.take(choice).toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => QuizScreen.practice(
          title: '${topic.name} Practice',
          questions: selected,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(
          Icons.bookmark_border,
          color: AppColors.primaryBlue,
        ),
        title: Text(topic.name),
        subtitle: topic.description != null && topic.description!.isNotEmpty
            ? Text(
                topic.description!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.play_circle_outline),
              color: AppColors.gold,
              tooltip: 'Practice this topic',
              onPressed: () => _startPractice(context, ref),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => QuestionListScreen(topic: topic)),
        ),
      ),
    );
  }
}

/// Lets the student pick how many random questions to be quizzed on —
/// mirrors picking a paper size (e.g. "give me 10 questions from these
/// five past exams") without needing a network round-trip: the sample is
/// drawn locally from whatever's already synced into Isar.
class _PracticeCountSheet extends StatelessWidget {
  final String topicName;

  const _PracticeCountSheet({required this.topicName});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Practice: $topicName',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            const Text(
              'How many random questions?',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            for (final count in _practiceCounts)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.quiz_outlined,
                  color: AppColors.primaryBlue,
                ),
                title: Text(
                  count == null ? 'All questions' : '$count questions',
                ),
                onTap: () => Navigator.of(context).pop(count ?? -1),
              ),
          ],
        ),
      ),
    );
  }
}
