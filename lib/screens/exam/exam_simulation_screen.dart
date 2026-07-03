import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/question.dart';
import '../../providers/content_providers.dart';
import '../../providers/core_providers.dart';
import '../../theme/app_colors.dart';
import 'exam_result_screen.dart';

/// Timed mock exam: unlike QuizScreen, answers are NOT revealed as correct
/// or incorrect while taking it — that only happens on ExamResultScreen,
/// same as a real paper. A single countdown covers the whole paper (not
/// per-question) and auto-submits when it hits zero, whatever's answered
/// so far.
class ExamSimulationScreen extends ConsumerStatefulWidget {
  final String subjectName;
  final List<Question> questions;
  final Duration duration;

  const ExamSimulationScreen({
    super.key,
    required this.subjectName,
    required this.questions,
    required this.duration,
  });

  @override
  ConsumerState<ExamSimulationScreen> createState() =>
      _ExamSimulationScreenState();
}

class _ExamSimulationScreenState extends ConsumerState<ExamSimulationScreen> {
  late Duration _remaining = widget.duration;
  Timer? _ticker;
  int _index = 0;
  final Map<int, String> _answers = {};
  bool _finishing = false;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _remaining -= const Duration(seconds: 1));
      if (_remaining <= Duration.zero) {
        _remaining = Duration.zero;
        _finish(autoSubmitted: true);
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _select(String answer) {
    setState(() => _answers[_index] = answer);
  }

  void _goTo(int index) {
    if (index < 0 || index >= widget.questions.length) return;
    setState(() => _index = index);
  }

  Future<void> _confirmSubmit() async {
    final unanswered = widget.questions.length - _answers.length;
    if (unanswered > 0) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Submit exam?'),
          content: Text(
            '$unanswered question${unanswered == 1 ? '' : 's'} still '
            "unanswered. You won't be able to change your answers after "
            'submitting.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Keep going'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Submit'),
            ),
          ],
        ),
      );
      if (proceed != true) return;
    }
    _finish(autoSubmitted: false);
  }

  Future<void> _finish({required bool autoSubmitted}) async {
    if (_finishing) return;
    _finishing = true;
    _ticker?.cancel();

    final repo = ref.read(attemptRepositoryProvider);
    var correct = 0;
    final reviews = <ExamReviewItem>[];
    for (var i = 0; i < widget.questions.length; i++) {
      final question = widget.questions[i];
      final answer = _answers[i];
      final isCorrect = answer != null && answer == question.correctAnswer;
      if (isCorrect) correct++;
      if (answer != null) {
        await repo.recordAttempt(
          questionServerId: question.serverId,
          studentAnswer: answer,
          isCorrect: isCorrect,
        );
      }
      reviews.add(
        ExamReviewItem(
          question: question,
          studentAnswer: answer,
          isCorrect: isCorrect,
        ),
      );
    }
    ref.invalidate(continueActivityProvider);
    ref.invalidate(progressSummaryProvider);
    ref.invalidate(practiceStreakProvider);

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => ExamResultScreen(
          subjectName: widget.subjectName,
          correct: correct,
          total: widget.questions.length,
          reviews: reviews,
          autoSubmitted: autoSubmitted,
        ),
      ),
    );
  }

  String _format(Duration d) {
    final minutes = d.inMinutes.toString().padLeft(2, '0');
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.questions[_index];
    final low = _remaining.inSeconds <= 60;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Leave exam?'),
            content: const Text('Your progress on this attempt will be lost.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Stay'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Leave'),
              ),
            ],
          ),
        );
        if (leave == true && context.mounted) Navigator.of(context).pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('${widget.subjectName} Exam'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Row(
                  children: [
                    Icon(
                      Icons.timer_outlined,
                      size: 18,
                      color: low ? AppColors.error : Colors.white,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _format(_remaining),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: low ? AppColors.error : Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.zero,
                child: LinearProgressIndicator(
                  value: (_index + 1) / widget.questions.length,
                  minHeight: 8,
                  backgroundColor: AppColors.border,
                  color: AppColors.gold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Question ${_index + 1} of ${widget.questions.length}',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                question.text,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: [
                    for (final option in question.options)
                      _ExamOptionTile(
                        option: option,
                        selected: _answers[_index] == option,
                        onTap: () => _select(option),
                      ),
                  ],
                ),
              ),
              Row(
                children: [
                  if (_index > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _goTo(_index - 1),
                        child: const Text('Previous'),
                      ),
                    ),
                  if (_index > 0) const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _index + 1 >= widget.questions.length
                          ? _confirmSubmit
                          : () => _goTo(_index + 1),
                      child: Text(
                        _index + 1 >= widget.questions.length
                            ? 'Submit Exam'
                            : 'Next',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExamOptionTile extends StatelessWidget {
  final String option;
  final bool selected;
  final VoidCallback onTap;

  const _ExamOptionTile({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.zero,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primaryBlue.withValues(alpha: 0.08)
                : AppColors.surface,
            border: Border.all(
              color: selected ? AppColors.primaryBlue : AppColors.border,
              width: selected ? 2 : 1,
            ),
            borderRadius: BorderRadius.zero,
          ),
          child: Row(
            children: [
              Expanded(child: Text(option)),
              if (selected)
                const Icon(
                  Icons.radio_button_checked,
                  color: AppColors.primaryBlue,
                  size: 20,
                )
              else
                const Icon(
                  Icons.radio_button_unchecked,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
