import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

const List<String> kValidStatuses = [
  'Idea',
  'Shortlisted',
  'Building',
  'Shipped',
];

const List<String> kValidCategories = [
  'AI & ML',
  'DevTools',
  'FinTech',
  'HealthTech',
  'EdTech',
  'Climate',
  'Web3',
  'Open Source',
];

class IdeaEndpoint extends Endpoint {
  final _random = Random();

  /// Lists ideas with optional filtering by [category], [status],
  /// case-insensitive [query], and [sort] (`newest`, `popular`, `title`).
  Future<List<Idea>> list(
    Session session, {
    String? category,
    String? status,
    String? query,
    String? sort,
  }) async {
    final normalizedCategory = _normalizeFilter(category);
    final normalizedStatus = _normalizeFilter(status);
    final normalizedQuery = query?.trim().toLowerCase() ?? '';
    final sortKey = (sort?.trim().toLowerCase() ?? 'newest');

    final rows = await Idea.db.find(
      session,
      where: (t) {
        Expression<dynamic> expr = Constant.bool(true);
        if (normalizedCategory != null) {
          expr = expr & t.category.equals(normalizedCategory);
        }
        if (normalizedStatus != null) {
          expr = expr & t.status.equals(normalizedStatus);
        }
        return expr;
      },
      orderBy: (t) => switch (sortKey) {
        'popular' => t.votes.desc(),
        'title' => t.title.asc(),
        _ => t.createdAt.desc(),
      },
    );

    if (normalizedQuery.isEmpty) {
      return rows;
    }

    return rows.where((idea) {
      final haystack = [
        idea.title,
        idea.summary,
        idea.category,
        idea.status,
        idea.authorName,
        ...idea.tags,
      ].join(' ').toLowerCase();
      return haystack.contains(normalizedQuery);
    }).toList();
  }

  /// Fetches a single idea by [id].
  Future<Idea> getById(Session session, int id) async {
    final idea = await Idea.db.findById(session, id);
    if (idea == null) {
      throw IdeaException(message: 'Idea #$id was not found.', field: 'id');
    }
    return idea;
  }

  /// Validates and creates a new idea in PostgreSQL.
  Future<Idea> create(Session session, Idea idea) async {
    final sanitized = _validateAndSanitize(idea, isNew: true);
    return Idea.db.insertRow(session, sanitized);
  }

  /// Validates and updates an existing idea.
  Future<Idea> update(Session session, Idea idea) async {
    final id = idea.id;
    if (id == null) {
      throw IdeaException(message: 'Idea ID is required for update.', field: 'id');
    }
    final existing = await Idea.db.findById(session, id);
    if (existing == null) {
      throw IdeaException(message: 'Idea #$id was not found.', field: 'id');
    }
    final sanitized = _validateAndSanitize(
      idea,
      isNew: false,
      existing: existing,
    );
    return Idea.db.updateRow(session, sanitized);
  }

  /// Transitions an idea's Kanban workflow [status].
  Future<Idea> setStatus(Session session, int id, String status) async {
    final trimmed = status.trim();
    if (!kValidStatuses.contains(trimmed)) {
      throw IdeaException(
        message: 'Invalid status "$trimmed". Expected one of: ${kValidStatuses.join(", ")}.',
        field: 'status',
      );
    }
    final existing = await getById(session, id);
    final updated = existing.copyWith(
      status: trimmed,
      updatedAt: DateTime.now().toUtc(),
    );
    return Idea.db.updateRow(session, updated);
  }

  /// Increments or decrements the aggregate vote count (floored at 0).
  Future<Idea> upvote(Session session, int id, bool increment) async {
    final existing = await getById(session, id);
    final nextVotes = increment
        ? existing.votes + 1
        : (existing.votes > 0 ? existing.votes - 1 : 0);
    final updated = existing.copyWith(
      votes: nextVotes,
      updatedAt: DateTime.now().toUtc(),
    );
    return Idea.db.updateRow(session, updated);
  }

  /// Deletes an idea by [id].
  Future<bool> delete(Session session, int id) async {
    final existing = await Idea.db.findById(session, id);
    if (existing == null) {
      throw IdeaException(message: 'Idea #$id was not found.', field: 'id');
    }
    await Idea.db.deleteRow(session, existing);
    return true;
  }

  /// Returns a random idea, automatically seeding sample ideas if empty.
  Future<Idea> random(Session session) async {
    var rows = await Idea.db.find(session);
    if (rows.isEmpty) {
      await seedSamples(session);
      rows = await Idea.db.find(session);
    }
    return rows[_random.nextInt(rows.length)];
  }

  /// Idempotently seeds 8 curated starter hackathon ideas if the table is empty.
  Future<int> seedSamples(Session session) async {
    final existingCount = await Idea.db.count(session);
    if (existingCount > 0) {
      return 0;
    }

    final now = DateTime.now().toUtc();
    final samples = <Idea>[
      Idea(
        title: 'AI PR Risk Reviewer',
        summary:
            'Automatically flags breaking API changes, missing tests, and security regressions right inside pull requests with concise fix suggestions.',
        category: 'DevTools',
        status: 'Building',
        tags: ['ai', 'github', 'ci-cd'],
        authorName: 'Nikunj Goyal',
        votes: 29,
        createdAt: now.subtract(const Duration(days: 6)),
        updatedAt: now.subtract(const Duration(hours: 8)),
      ),
      Idea(
        title: 'Voice-First Study Companion',
        summary:
            'Turns lecture slides and textbook PDFs into interactive spaced-repetition voice quizzes that adapt to weak concepts in real time.',
        category: 'EdTech',
        status: 'Shortlisted',
        tags: ['voice', 'llm', 'education'],
        authorName: 'Ananya Verma',
        votes: 24,
        createdAt: now.subtract(const Duration(days: 5)),
        updatedAt: now.subtract(const Duration(hours: 14)),
      ),
      Idea(
        title: 'Carbon-Aware Cloud Scheduler',
        summary:
            'Shifts non-urgent batch jobs and model training workloads to regions and hours with the cleanest electricity grid mix.',
        category: 'Climate',
        status: 'Shipped',
        tags: ['sustainability', 'kubernetes', 'api'],
        authorName: 'Rohan Mehta',
        votes: 31,
        createdAt: now.subtract(const Duration(days: 8)),
        updatedAt: now.subtract(const Duration(hours: 4)),
      ),
      Idea(
        title: 'Instant Split-Bill Receipt Scanner',
        summary:
            'Snap a group dinner receipt to auto-assign line items, tax, and tip using on-device OCR with one-tap UPI settlement links.',
        category: 'FinTech',
        status: 'Idea',
        tags: ['ocr', 'payments', 'mobile'],
        authorName: 'Priya Sharma',
        votes: 18,
        createdAt: now.subtract(const Duration(days: 3)),
        updatedAt: now.subtract(const Duration(days: 1)),
      ),
      Idea(
        title: 'TriageSense ER Assistant',
        summary:
            'Helps clinic staff summarize patient intake notes, surface drug-interaction alerts, and prioritize urgent cases cleanly.',
        category: 'HealthTech',
        status: 'Shortlisted',
        tags: ['healthcare', 'nlp', 'safety'],
        authorName: 'Dr. Kabir Patel',
        votes: 22,
        createdAt: now.subtract(const Duration(days: 4)),
        updatedAt: now.subtract(const Duration(hours: 20)),
      ),
      Idea(
        title: 'OpenAPI Mock Sandbox Generator',
        summary:
            'Paste any OpenAPI spec and spin up a stateful mock Serverpod endpoint with realistic fixture data and latency simulation.',
        category: 'Open Source',
        status: 'Building',
        tags: ['serverpod', 'openapi', 'testing'],
        authorName: 'Devansh Kulkarni',
        votes: 27,
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(hours: 3)),
      ),
      Idea(
        title: 'Micro-Grant Milestone Vault',
        summary:
            'Transparent escrow board for student hackathons and OSS grants that releases payouts automatically when deliverables are verified.',
        category: 'Web3',
        status: 'Idea',
        tags: ['grants', 'trust', 'oss'],
        authorName: 'Meera Nair',
        votes: 14,
        createdAt: now.subtract(const Duration(days: 1)),
        updatedAt: now.subtract(const Duration(hours: 10)),
      ),
      Idea(
        title: 'Meeting Action Extractor',
        summary:
            'Listens to short standup clips and turns decisions, owners, and deadlines directly into structured Kanban cards with zero manual typing.',
        category: 'AI & ML',
        status: 'Shipped',
        tags: ['speech-to-text', 'productivity', 'agents'],
        authorName: 'Aarav Joshi',
        votes: 35,
        createdAt: now.subtract(const Duration(days: 7)),
        updatedAt: now.subtract(const Duration(hours: 2)),
      ),
    ];

    await Idea.db.insert(session, samples);
    return samples.length;
  }

  /// Computes live server-side KPI counts, distributions, and leaderboard.
  Future<IdeaStats> stats(Session session) async {
    final rows = await Idea.db.find(
      session,
      orderBy: (t) => t.votes.desc(),
    );

    final categoryCounts = <String, int>{};
    final statusCounts = <String, int>{
      for (final s in kValidStatuses) s: 0,
    };

    var totalVotes = 0;
    for (final idea in rows) {
      totalVotes += idea.votes;
      categoryCounts[idea.category] = (categoryCounts[idea.category] ?? 0) + 1;
      statusCounts[idea.status] = (statusCounts[idea.status] ?? 0) + 1;
    }

    return IdeaStats(
      totalIdeas: rows.length,
      totalVotes: totalVotes,
      shortlistedCount: statusCounts['Shortlisted'] ?? 0,
      buildingCount: statusCounts['Building'] ?? 0,
      shippedCount: statusCounts['Shipped'] ?? 0,
      categoryCounts: categoryCounts,
      statusCounts: statusCounts,
      topIdeas: rows.take(5).toList(),
    );
  }

  String? _normalizeFilter(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty || trimmed.toLowerCase() == 'all') {
      return null;
    }
    return trimmed;
  }

  Idea _validateAndSanitize(
    Idea idea, {
    required bool isNew,
    Idea? existing,
  }) {
    final title = idea.title.trim();
    if (title.length < 3 || title.length > 90) {
      throw IdeaException(
        message: 'Title must be between 3 and 90 characters.',
        field: 'title',
      );
    }

    final summary = idea.summary.trim();
    if (summary.length < 10 || summary.length > 600) {
      throw IdeaException(
        message: 'Summary must be between 10 and 600 characters.',
        field: 'summary',
      );
    }

    final category = idea.category.trim();
    if (!kValidCategories.contains(category)) {
      throw IdeaException(
        message: 'Please select a valid track category.',
        field: 'category',
      );
    }

    final status = idea.status.trim().isEmpty ? 'Idea' : idea.status.trim();
    if (!kValidStatuses.contains(status)) {
      throw IdeaException(
        message: 'Invalid workflow status "$status".',
        field: 'status',
      );
    }

    final authorName = idea.authorName.trim().isEmpty
        ? 'Anonymous Builder'
        : idea.authorName.trim();
    if (authorName.length > 60) {
      throw IdeaException(
        message: 'Author name must be 60 characters or fewer.',
        field: 'authorName',
      );
    }

    final cleanTags = idea.tags
        .map((t) => t.trim().toLowerCase())
        .where((t) => t.isNotEmpty)
        .toSet()
        .take(6)
        .toList();

    final now = DateTime.now().toUtc();
    return Idea(
      id: isNew ? null : existing!.id,
      title: title,
      summary: summary,
      category: category,
      status: status,
      tags: cleanTags,
      authorName: authorName,
      votes: isNew ? (idea.votes < 0 ? 0 : idea.votes) : existing!.votes,
      createdAt: isNew ? now : existing!.createdAt,
      updatedAt: now,
    );
  }
}
