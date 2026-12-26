import 'package:ideaspark_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Idea endpoint', (sessionBuilder, endpoints) {
    test('seedSamples inserts 8 starter ideas idempotently', () async {
      final firstCount = await endpoints.idea.seedSamples(sessionBuilder);
      expect(firstCount, 8);

      final secondCount = await endpoints.idea.seedSamples(sessionBuilder);
      expect(secondCount, 0);

      final list = await endpoints.idea.list(sessionBuilder);
      expect(list.length, 8);
    });

    test('create -> upvote -> setStatus -> delete roundtrip works', () async {
      final now = DateTime.now().toUtc();
      final created = await endpoints.idea.create(
        sessionBuilder,
        Idea(
          title: 'Serverpod Live Demo Builder',
          summary: 'Spin up instant hackathon backends with typed Dart APIs.',
          category: 'DevTools',
          status: 'Idea',
          tags: ['serverpod', 'dart'],
          authorName: 'Nikunj',
          votes: 0,
          createdAt: now,
          updatedAt: now,
        ),
      );
      expect(created.id, isNotNull);

      final upvoted = await endpoints.idea.upvote(
        sessionBuilder,
        created.id!,
        true,
      );
      expect(upvoted.votes, 1);

      final floored = await endpoints.idea.upvote(
        sessionBuilder,
        created.id!,
        false,
      );
      expect(floored.votes, 0);

      final flooredAgain = await endpoints.idea.upvote(
        sessionBuilder,
        created.id!,
        false,
      );
      expect(flooredAgain.votes, 0);

      final moved = await endpoints.idea.setStatus(
        sessionBuilder,
        created.id!,
        'Building',
      );
      expect(moved.status, 'Building');

      final deleted = await endpoints.idea.delete(sessionBuilder, created.id!);
      expect(deleted, isTrue);
    });

    test('stats returns live totals and leaderboard', () async {
      await endpoints.idea.seedSamples(sessionBuilder);
      final stats = await endpoints.idea.stats(sessionBuilder);
      expect(stats.totalIdeas, 8);
      expect(stats.totalVotes, greaterThan(0));
      expect(stats.topIdeas, isNotEmpty);
    });

    test('validation throws IdeaException for short title', () async {
      final now = DateTime.now().toUtc();
      expect(
        () => endpoints.idea.create(
          sessionBuilder,
          Idea(
            title: 'Hi',
            summary: 'Valid summary text that is long enough.',
            category: 'AI & ML',
            status: 'Idea',
            tags: const [],
            authorName: 'Tester',
            votes: 0,
            createdAt: now,
            updatedAt: now,
          ),
        ),
        throwsA(isA<IdeaException>()),
      );
    });
  });
}
