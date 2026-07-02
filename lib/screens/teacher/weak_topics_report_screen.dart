import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/content_providers.dart';
import '../../providers/dashboard_providers.dart';
import '../../theme/app_colors.dart';

class WeakTopicsReportScreen extends ConsumerStatefulWidget {
  const WeakTopicsReportScreen({super.key});

  @override
  ConsumerState<WeakTopicsReportScreen> createState() =>
      _WeakTopicsReportScreenState();
}

class _WeakTopicsReportScreenState
    extends ConsumerState<WeakTopicsReportScreen> {
  String? _subjectServerId;

  @override
  Widget build(BuildContext context) {
    final subjectsAsync = ref.watch(subjectsProvider);
    final gapsAsync = ref.watch(dashboardGapsProvider(_subjectServerId));

    return Scaffold(
      appBar: AppBar(title: const Text('Class Weak Topics')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: subjectsAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, _) => const SizedBox.shrink(),
              data: (subjects) => DropdownButtonFormField<String?>(
                initialValue: _subjectServerId,
                decoration: const InputDecoration(labelText: 'Subject'),
                items: [
                  const DropdownMenuItem(
                    value: null,
                    child: Text('All subjects'),
                  ),
                  for (final subject in subjects)
                    DropdownMenuItem(
                      value: subject.serverId,
                      child: Text(subject.name),
                    ),
                ],
                onChanged: (value) =>
                    setState(() => _subjectServerId = value),
              ),
            ),
          ),
          Expanded(
            child: gapsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
              data: (gaps) {
                if (gaps.isEmpty) {
                  return const Center(
                    child: Text(
                      'No widespread weak topics found for this selection.',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: gaps.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final gap = gaps[index];
                    final name = gap is Map
                        ? (gap['topic_name']?.toString() ??
                              gap['name']?.toString() ??
                              'Topic')
                        : gap.toString();
                    final strugglingCount = gap is Map
                        ? gap['struggling_count'] ?? gap['student_count']
                        : null;
                    return Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.warning_amber_rounded,
                          color: AppColors.warning,
                        ),
                        title: Text(name),
                        subtitle: strugglingCount != null
                            ? Text('$strugglingCount students struggling')
                            : null,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
