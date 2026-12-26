// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:ideaspark_client/ideaspark_client.dart';

class StatsOverview extends StatelessWidget {
  const StatsOverview({super.key, required this.stats});

  final IdeaStats? stats;

  @override
  Widget build(BuildContext context) {
    final s = stats;
    final items = [
      _KpiItem(
        label: 'Total Ideas',
        value: s == null ? '—' : '${s.totalIdeas}',
        icon: Icons.lightbulb_outline_rounded,
        color: const Color(0xFF5B5CF6),
      ),
      _KpiItem(
        label: 'Total Upvotes',
        value: s == null ? '—' : '${s.totalVotes}',
        icon: Icons.trending_up_rounded,
        color: const Color(0xFFEC4899),
      ),
      _KpiItem(
        label: 'Shortlisted',
        value: s == null ? '—' : '${s.shortlistedCount}',
        icon: Icons.bookmark_added_outlined,
        color: const Color(0xFF0EA5E9),
      ),
      _KpiItem(
        label: 'Building / Shipped',
        value: s == null ? '—' : '${s.buildingCount + s.shippedCount}',
        icon: Icons.rocket_launch_outlined,
        color: const Color(0xFF10B981),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 4
            : constraints.maxWidth >= 520
                ? 2
                : 1;
        final width = (constraints.maxWidth - (columns - 1) * 14) / columns;

        return Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            for (final item in items)
              SizedBox(
                width: width,
                child: _KpiCard(item: item),
              ),
          ],
        );
      },
    );
  }
}

class _KpiItem {
  const _KpiItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({required this.item});

  final _KpiItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: item.color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(item.icon, color: item.color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.value,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
