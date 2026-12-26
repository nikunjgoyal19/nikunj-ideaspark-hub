// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:ideaspark_client/ideaspark_client.dart';

import '../models/idea_taxonomy.dart';

class RandomSparkDialog extends StatelessWidget {
  const RandomSparkDialog({
    super.key,
    required this.idea,
    required this.onSpinAgain,
    required this.onUpvote,
    required this.onShortlist,
  });

  final Idea idea;
  final VoidCallback onSpinAgain;
  final VoidCallback onUpvote;
  final VoidCallback? onShortlist;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final color = IdeaTaxonomy.categoryColor(idea.category);

    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.auto_awesome_rounded, color: Color(0xFF5B5CF6)),
          const SizedBox(width: 10),
          Text('Random Spark', style: textTheme.titleLarge),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                Chip(
                  label: Text(idea.category),
                  backgroundColor: color.withValues(alpha: 0.14),
                  side: BorderSide.none,
                  labelStyle: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Chip(
                  label: Text(idea.status),
                  side: BorderSide.none,
                ),
                Chip(
                  avatar: const Icon(Icons.arrow_upward_rounded, size: 16),
                  label: Text('${idea.votes}'),
                  side: BorderSide.none,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(idea.title, style: textTheme.headlineSmall),
            const SizedBox(height: 10),
            Text(
              idea.summary,
              style: textTheme.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Pitched by ${idea.authorName}',
              style: textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
        OutlinedButton.icon(
          onPressed: onUpvote,
          icon: const Icon(Icons.thumb_up_outlined, size: 16),
          label: const Text('Upvote'),
        ),
        if (onShortlist != null)
          OutlinedButton.icon(
            onPressed: onShortlist,
            icon: const Icon(Icons.bookmark_add_outlined, size: 16),
            label: const Text('Shortlist'),
          ),
        FilledButton.icon(
          onPressed: onSpinAgain,
          icon: const Icon(Icons.casino_outlined, size: 18),
          label: const Text('Spin Again'),
        ),
      ],
    );
  }
}
