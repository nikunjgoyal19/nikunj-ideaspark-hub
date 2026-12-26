// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ideaspark/screens/ideas_hub_screen.dart';
import 'package:ideaspark/services/idea_api.dart';
import 'package:ideaspark_client/ideaspark_client.dart';

class _FakeIdeaApi extends IdeaApi {
  final List<Idea> _items = [
    Idea(
      id: 1,
      title: 'AI PR Risk Reviewer',
      summary: 'Flags breaking API changes and regressions inside pull requests.',
      category: 'DevTools',
      status: 'Building',
      tags: ['ai', 'github'],
      authorName: 'Nikunj Goyal',
      votes: 12,
      createdAt: DateTime.utc(2026, 12, 20),
      updatedAt: DateTime.utc(2026, 12, 20),
    ),
  ];

  @override
  Future<List<Idea>> listIdeas({
    String? category,
    String? status,
    String? query,
    String sort = 'newest',
  }) async {
    return List<Idea>.from(_items);
  }

  @override
  Future<IdeaStats> fetchStats() async {
    return IdeaStats(
      totalIdeas: _items.length,
      totalVotes: _items.fold<int>(0, (sum, i) => sum + i.votes),
      shortlistedCount: 0,
      buildingCount: 1,
      shippedCount: 0,
      categoryCounts: const {'DevTools': 1},
      statusCounts: const {
        'Idea': 0,
        'Shortlisted': 0,
        'Building': 1,
        'Shipped': 0,
      },
      topIdeas: List<Idea>.from(_items),
    );
  }
}

void main() {
  testWidgets('IdeaSpark renders header, KPIs, and idea card', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: IdeasHubScreen(
          isDark: false,
          onToggleTheme: () {},
          api: _FakeIdeaApi(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('IdeaSpark'), findsOneWidget);
    expect(find.text('AI PR Risk Reviewer'), findsOneWidget);
    expect(find.text('Pitch Idea'), findsOneWidget);
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Board'), findsOneWidget);
    expect(find.text('Insights'), findsOneWidget);
  });
}
