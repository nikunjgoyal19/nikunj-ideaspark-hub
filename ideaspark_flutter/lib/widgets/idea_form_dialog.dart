// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:ideaspark_client/ideaspark_client.dart';

import '../models/idea_taxonomy.dart';

class IdeaFormDialog extends StatefulWidget {
  const IdeaFormDialog({super.key, this.existing});

  final Idea? existing;

  @override
  State<IdeaFormDialog> createState() => _IdeaFormDialogState();
}

class _IdeaFormDialogState extends State<IdeaFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _summaryController;
  late final TextEditingController _authorController;
  late final TextEditingController _tagsController;
  late String _category;
  late String _status;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleController = TextEditingController(text: e?.title ?? '');
    _summaryController = TextEditingController(text: e?.summary ?? '');
    _authorController = TextEditingController(text: e?.authorName ?? '');
    _tagsController = TextEditingController(text: e?.tags.join(', ') ?? '');
    _category = e?.category ?? IdeaTaxonomy.categories.first;
    _status = e?.status ?? IdeaTaxonomy.statuses.first;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _summaryController.dispose();
    _authorController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final tags = _tagsController.text
        .split(',')
        .map((t) => t.trim().toLowerCase())
        .where((t) => t.isNotEmpty)
        .toSet()
        .take(6)
        .toList();

    final now = DateTime.now().toUtc();
    final result = Idea(
      id: widget.existing?.id,
      title: _titleController.text.trim(),
      summary: _summaryController.text.trim(),
      category: _category,
      status: _status,
      tags: tags,
      authorName: _authorController.text.trim().isEmpty
          ? 'Anonymous Builder'
          : _authorController.text.trim(),
      votes: widget.existing?.votes ?? 0,
      createdAt: widget.existing?.createdAt ?? now,
      updatedAt: now,
    );
    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;

    return AlertDialog(
      title: Text(isEdit ? 'Edit Hackathon Idea' : 'Pitch a New Idea'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Idea Title',
                    hintText: 'e.g., AI PR Risk Reviewer',
                  ),
                  validator: (v) {
                    final t = v?.trim() ?? '';
                    if (t.length < 3) {
                      return 'Title must be at least 3 characters.';
                    }
                    if (t.length > 90) {
                      return 'Title must be 90 characters or fewer.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _summaryController,
                  minLines: 3,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: 'Elevator Pitch',
                    hintText: 'What problem does it solve and how?',
                    alignLabelWithHint: true,
                  ),
                  validator: (v) {
                    final t = v?.trim() ?? '';
                    if (t.length < 10) {
                      return 'Summary must be at least 10 characters.';
                    }
                    if (t.length > 600) {
                      return 'Summary must be 600 characters or fewer.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _category,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Track'),
                        items: [
                          for (final c in IdeaTaxonomy.categories)
                            DropdownMenuItem(value: c, child: Text(c)),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _category = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _status,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Stage'),
                        items: [
                          for (final s in IdeaTaxonomy.statuses)
                            DropdownMenuItem(value: s, child: Text(s)),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _status = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _authorController,
                  decoration: const InputDecoration(
                    labelText: 'Your Name',
                    hintText: 'e.g., Nikunj Goyal',
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _tagsController,
                  decoration: const InputDecoration(
                    labelText: 'Tags (comma-separated)',
                    hintText: 'ai, flutter, serverpod',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(isEdit ? 'Save Changes' : 'Publish Idea'),
        ),
      ],
    );
  }
}
