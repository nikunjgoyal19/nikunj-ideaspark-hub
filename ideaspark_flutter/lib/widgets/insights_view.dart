// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:ideaspark_client/ideaspark_client.dart';

import '../models/idea_taxonomy.dart';

class InsightsView extends StatelessWidget {
  const InsightsView({super.key, required this.stats});

  final IdeaStats? stats;

  @override
  Widget build(BuildContext context) {
    final s = stats;
    final textTheme = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    if (s == null || s.totalIdeas == 0) {
      return Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: Text(
              'Add or seed ideas to unlock live track and pipeline analytics.',
              style: textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
            ),
          ),
        ),
      );
    }

    final sortedCategories = s.categoryCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 860;
        final trackCard = Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Track Distribution', style: textTheme.titleLarge),
                const SizedBox(height: 16),
                for (final entry in sortedCategories)
                  _BarRow(
                    label: entry.key,
                    count: entry.value,
                    total: s.totalIdeas,
                    color: IdeaTaxonomy.categoryColor(entry.key),
                  ),
              ],
            ),
          ),
        );

        final stageCard = Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pipeline Stages', style: textTheme.titleLarge),
                const SizedBox(height: 16),
                for (final status in IdeaTaxonomy.statuses)
                  _BarRow(
                    label: status,
                    count: s.statusCounts[status] ?? 0,
                    total: s.totalIdeas,
                    color: IdeaTaxonomy.statusColor(status),
                  ),
              ],
            ),
          ),
        );

        final leaderboardCard = Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Top-Voted Leaderboard', style: textTheme.titleLarge),
                const SizedBox(height: 12),
                for (var i = 0; i < s.topIdeas.length; i++)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: i == 0
                          ? const Color(0xFFF59E0B).withValues(alpha: 0.2)
                          : cs.primaryContainer,
                      child: Text(
                        '#${i + 1}',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: i == 0
                              ? const Color(0xFFD97706)
                              : cs.onPrimaryContainer,
                        ),
                      ),
                    ),
                    title: Text(
                      s.topIdeas[i].title,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      '${s.topIdeas[i].category} · ${s.topIdeas[i].authorName}',
                    ),
                    trailing: Chip(
                      avatar: const Icon(Icons.arrow_upward_rounded, size: 15),
                      label: Text('${s.topIdeas[i].votes}'),
                      side: BorderSide.none,
                    ),
                  ),
              ],
            ),
          ),
        );

        if (isWide) {
          return Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: trackCard),
                  const SizedBox(width: 16),
                  Expanded(child: stageCard),
                ],
              ),
              const SizedBox(height: 16),
              leaderboardCard,
            ],
          );
        }

        return Column(
          children: [
            trackCard,
            const SizedBox(height: 16),
            stageCard,
            const SizedBox(height: 16),
            leaderboardCard,
          ],
        );
      },
    );
  }
}

class _BarRow extends StatelessWidget {
  const _BarRow({
    required this.label,
    required this.count,
    required this.total,
    required this.color,
  });

  final String label;
  final int count;
  final int total;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : count / total;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: textTheme.bodyMedium),
              Text(
                '$count (${(ratio * 100).round()}%)',
                style: textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 10,
              color: color,
              backgroundColor: color.withValues(alpha: 0.14),
            ),
          ),
        ],
      ),
    );
  }
}
