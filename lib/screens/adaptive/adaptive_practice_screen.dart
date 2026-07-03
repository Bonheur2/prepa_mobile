import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/core_providers.dart';
import '../../services/api_exception.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gold_cta_button.dart';
import '../../widgets/offline_banner.dart';
import '../quiz/quiz_screen.dart';

/// One-tap adaptive practice. Requires connectivity — the server picks
/// questions from the student's mastery gaps — so the CTA is disabled
/// offline via OfflineBanner + the isOnline check below.
class AdaptivePracticeScreen extends ConsumerStatefulWidget {
  const AdaptivePracticeScreen({super.key});

  @override
  ConsumerState<AdaptivePracticeScreen> createState() =>
      _AdaptivePracticeScreenState();
}

class _AdaptivePracticeScreenState
    extends ConsumerState<AdaptivePracticeScreen> {
  bool _requesting = false;

  Future<void> _startPractice() async {
    setState(() => _requesting = true);
    try {
      final result = await ref
          .read(adaptiveRepositoryProvider)
          .requestAdaptiveQuiz();
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => QuizScreen.withQuestions(
            quiz: result.quiz,
            questions: result.questions,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      final message = e is ApiException ? e.message : 'Something went wrong';
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => _requesting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isOnline = ref.watch(connectivityStatusProvider).valueOrNull ?? true;

    return Scaffold(
      appBar: AppBar(title: const Text('Adaptive Practice')),
      body: Column(
        children: [
          const OfflineBanner(),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.auto_graph,
                      size: 72,
                      color: AppColors.primaryBlue,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Practice My Weak Topics',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'We build a short quiz targeting the topics you struggle with most.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 28),
                    _requesting
                        ? const CircularProgressIndicator()
                        : GoldCtaButton(
                            label: 'Start Adaptive Quiz',
                            icon: Icons.play_arrow_rounded,
                            onPressed: isOnline ? _startPractice : null,
                          ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
