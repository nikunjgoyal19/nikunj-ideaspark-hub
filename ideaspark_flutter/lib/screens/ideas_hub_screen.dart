// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:ideaspark_client/ideaspark_client.dart';

import '../models/idea_taxonomy.dart';
import '../services/idea_api.dart';
import '../widgets/brand_header.dart';
import '../widgets/idea_card.dart';
import '../widgets/idea_form_dialog.dart';
import '../widgets/insights_view.dart';
import '../widgets/kanban_board.dart';
import '../widgets/random_spark_dialog.dart';
import '../widgets/stats_overview.dart';

enum _HubTab { discover, board, insights }

class IdeasHubScreen extends StatefulWidget {
  const IdeasHubScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
    this.api,
  });

  final bool isDark;
  final VoidCallback onToggleTheme;
  final IdeaApi? api;

  @override
  State<IdeasHubScreen> createState() => _IdeasHubScreenState();
}

class _IdeasHubScreenState extends State<IdeasHubScreen> {
  late final IdeaApi _api = widget.api ?? IdeaApi();
  final _searchController = TextEditingController();
  final Set<int> _upvotedIds = <int>{};

  _HubTab _activeTab = _HubTab.discover;
  String? _selectedCategory;
  String? _selectedStatus;
  String _sortBy = 'newest';

  List<Idea> _ideas = const [];
  List<Idea> _allIdeas = const [];
  IdeaStats? _stats;
  bool _loading = true;
  bool _isLive = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData({bool showSpinner = false}) async {
    if (showSpinner) {
      setState(() {
        _loading = true;
        _errorMessage = null;
      });
    }
    try {
      final results = await Future.wait([
        _api.listIdeas(
          category: _selectedCategory,
          status: _selectedStatus,
          query: _searchController.text,
          sort: _sortBy,
        ),
        _api.listIdeas(sort: 'newest'),
        _api.fetchStats(),
      ]);

      var filtered = results[0] as List<Idea>;
      var all = results[1] as List<Idea>;
      var stats = results[2] as IdeaStats;

      if (!mounted) return;
      setState(() {
        _ideas = filtered;
        _allIdeas = all;
        _stats = stats;
        _isLive = true;
        _loading = false;
        _errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLive = false;
        _loading = false;
        _errorMessage = 'Could not reach the Serverpod API: $e';
      });
    }
  }

  void _showToast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _openCreateDialog() async {
    final created = await showDialog<Idea>(
      context: context,
      builder: (_) => const IdeaFormDialog(),
    );
    if (created == null) return;
    try {
      await _api.createIdea(created);
      _showToast('Idea published!');
      await _loadData();
    } catch (e) {
      _showToast('Failed to publish: $e');
    }
  }

  Future<void> _openEditDialog(Idea idea) async {
    final edited = await showDialog<Idea>(
      context: context,
      builder: (_) => IdeaFormDialog(existing: idea),
    );
    if (edited == null) return;
    try {
      await _api.updateIdea(edited);
      _showToast('Idea updated');
      await _loadData();
    } catch (e) {
      _showToast('Failed to update: $e');
    }
  }

  Future<void> _confirmDelete(Idea idea) async {
    final id = idea.id;
    if (id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete idea?'),
        content: Text('Remove "${idea.title}" permanently from the hub?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await _api.deleteIdea(id);
      _upvotedIds.remove(id);
      _showToast('Idea deleted');
      await _loadData();
    } catch (e) {
      _showToast('Delete failed: $e');
    }
  }

  Future<void> _toggleUpvote(Idea idea) async {
    final id = idea.id;
    if (id == null) return;
    final alreadyUpvoted = _upvotedIds.contains(id);
    try {
      await _api.upvote(id, increment: !alreadyUpvoted);
      setState(() {
        if (alreadyUpvoted) {
          _upvotedIds.remove(id);
        } else {
          _upvotedIds.add(id);
        }
      });
      await _loadData();
    } catch (e) {
      _showToast('Upvote failed: $e');
    }
  }

  Future<void> _moveStatus(Idea idea, String nextStatus) async {
    final id = idea.id;
    if (id == null) return;
    try {
      await _api.setStatus(id, nextStatus);
      _showToast('Moved to $nextStatus');
      await _loadData();
    } catch (e) {
      _showToast('Status update failed: $e');
    }
  }

  Future<void> _seedSamples() async {
    try {
      final count = await _api.seedSamples();
      _showToast(
        count > 0
            ? 'Seeded $count starter hackathon ideas!'
            : 'Ideas already exist in database.',
      );
      await _loadData();
    } catch (e) {
      _showToast('Seed failed: $e');
    }
  }

  Future<void> _showRandomSpark() async {
    try {
      var idea = await _api.randomIdea();
      await _loadData();
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setDialogState) => RandomSparkDialog(
            idea: idea,
            onSpinAgain: () async {
              final next = await _api.randomIdea();
              setDialogState(() => idea = next);
            },
            onUpvote: () async {
              final id = idea.id;
              if (id == null) return;
              final updated = await _api.upvote(id, increment: true);
              setDialogState(() => idea = updated);
              await _loadData();
            },
            onShortlist: idea.status == 'Shortlisted'
                ? null
                : () async {
                    final id = idea.id;
                    if (id == null) return;
                    final updated = await _api.setStatus(id, 'Shortlisted');
                    setDialogState(() => idea = updated);
                    await _loadData();
                  },
          ),
        ),
      );
    } catch (e) {
      _showToast('Could not fetch a random spark: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1240),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                BrandHeader(
                  isDark: widget.isDark,
                  isLive: _isLive,
                  onToggleTheme: widget.onToggleTheme,
                  onRandomSpark: _showRandomSpark,
                  onPitchIdea: _openCreateDialog,
                ),
                const SizedBox(height: 18),
                StatsOverview(stats: _stats),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SegmentedButton<_HubTab>(
                      segments: const [
                        ButtonSegment(
                          value: _HubTab.discover,
                          label: Text('Discover'),
                          icon: Icon(Icons.explore_outlined, size: 18),
                        ),
                        ButtonSegment(
                          value: _HubTab.board,
                          label: Text('Board'),
                          icon: Icon(Icons.view_kanban_outlined, size: 18),
                        ),
                        ButtonSegment(
                          value: _HubTab.insights,
                          label: Text('Insights'),
                          icon: Icon(Icons.insights_outlined, size: 18),
                        ),
                      ],
                      selected: {_activeTab},
                      onSelectionChanged: (selection) {
                        setState(() => _activeTab = selection.first);
                      },
                    ),
                    if (_allIdeas.isEmpty && !_loading && _errorMessage == null)
                      OutlinedButton.icon(
                        onPressed: _seedSamples,
                        icon: const Icon(Icons.auto_fix_high_rounded, size: 18),
                        label: const Text('Seed Starter Ideas'),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 64),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_errorMessage != null)
                  Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        children: [
                          Icon(
                            Icons.cloud_off_rounded,
                            size: 42,
                            color: cs.error,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Connection Unavailable',
                            style: textTheme.titleLarge,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _errorMessage!,
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium?.copyWith(
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () => _loadData(showSpinner: true),
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Retry Connection'),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (_activeTab == _HubTab.discover) ...[
                  _buildFilterBar(context),
                  const SizedBox(height: 16),
                  if (_ideas.isEmpty)
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(36),
                        child: Column(
                          children: [
                            Icon(
                              Icons.lightbulb_outline_rounded,
                              size: 44,
                              color: cs.primary,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'No matching ideas yet',
                              style: textTheme.titleLarge,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Pitch a fresh hackathon concept or load 8 curated starter ideas.',
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium?.copyWith(
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 18),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              alignment: WrapAlignment.center,
                              children: [
                                OutlinedButton.icon(
                                  onPressed: _seedSamples,
                                  icon: const Icon(
                                    Icons.auto_fix_high_rounded,
                                    size: 18,
                                  ),
                                  label: const Text('Seed Starter Ideas'),
                                ),
                                FilledButton.icon(
                                  onPressed: _openCreateDialog,
                                  icon: const Icon(Icons.add_rounded, size: 18),
                                  label: const Text('Pitch Idea'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final cols = constraints.maxWidth >= 980
                            ? 3
                            : constraints.maxWidth >= 640
                                ? 2
                                : 1;
                        final width =
                            (constraints.maxWidth - (cols - 1) * 16) / cols;

                        return Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            for (final idea in _ideas)
                              SizedBox(
                                width: width,
                                child: IdeaCard(
                                  idea: idea,
                                  isUpvoted:
                                      idea.id != null &&
                                      _upvotedIds.contains(idea.id),
                                  onUpvote: () => _toggleUpvote(idea),
                                  onEdit: () => _openEditDialog(idea),
                                  onDelete: () => _confirmDelete(idea),
                                  onAdvanceStatus:
                                      IdeaTaxonomy.nextStatus(idea.status) ==
                                              null
                                          ? null
                                          : () => _moveStatus(
                                                idea,
                                                IdeaTaxonomy.nextStatus(
                                                  idea.status,
                                                )!,
                                              ),
                                  onTagTap: (tag) {
                                    _searchController.text = tag;
                                    _loadData();
                                  },
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                ] else if (_activeTab == _HubTab.board)
                  KanbanBoard(
                    ideas: _allIdeas,
                    onMoveStatus: _moveStatus,
                    onUpvote: _toggleUpvote,
                  )
                else
                  InsightsView(stats: _stats),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterBar(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < 720;
            final searchField = TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search ideas, tags, or builders...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchController.clear();
                          _loadData();
                        },
                      ),
              ),
              onChanged: (_) => _loadData(),
            );

            final stageDropdown = SizedBox(
              width: isCompact ? double.infinity : 170,
              child: DropdownButtonFormField<String>(
                initialValue: _selectedStatus ?? 'All',
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Stage'),
                items: [
                  const DropdownMenuItem(value: 'All', child: Text('All Stages')),
                  for (final s in IdeaTaxonomy.statuses)
                    DropdownMenuItem(value: s, child: Text(s)),
                ],
                onChanged: (v) {
                  setState(() {
                    _selectedStatus = (v == null || v == 'All') ? null : v;
                  });
                  _loadData();
                },
              ),
            );

            final sortDropdown = SizedBox(
              width: isCompact ? double.infinity : 170,
              child: DropdownButtonFormField<String>(
                initialValue: _sortBy,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Sort'),
                items: [
                  for (final entry in IdeaTaxonomy.sortOptions)
                    DropdownMenuItem(
                      value: entry.key,
                      child: Text(entry.value),
                    ),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => _sortBy = v);
                  _loadData();
                },
              ),
            );

            if (isCompact) {
              return Column(
                children: [
                  searchField,
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: stageDropdown),
                      const SizedBox(width: 10),
                      Expanded(child: sortDropdown),
                    ],
                  ),
                ],
              );
            }

            return Row(
              children: [
                Expanded(child: searchField),
                const SizedBox(width: 12),
                stageDropdown,
                const SizedBox(width: 12),
                sortDropdown,
              ],
            );
          },
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: const Text('All Tracks'),
                  selected: _selectedCategory == null,
                  onSelected: (_) {
                    setState(() => _selectedCategory = null);
                    _loadData();
                  },
                ),
              ),
              for (final cat in IdeaTaxonomy.categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: _selectedCategory == cat,
                    onSelected: (selected) {
                      setState(() => _selectedCategory = selected ? cat : null);
                      _loadData();
                    },
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
