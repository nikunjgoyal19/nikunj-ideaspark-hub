import 'package:ideaspark_client/ideaspark_client.dart';

import '../client.dart';

class IdeaApi {
  Future<List<Idea>> listIdeas({
    String? category,
    String? status,
    String? query,
    String sort = 'newest',
  }) {
    return client.idea.list(
      category: category,
      status: status,
      query: query,
      sort: sort,
    );
  }

  Future<IdeaStats> fetchStats() => client.idea.stats();

  Future<Idea> createIdea(Idea idea) => client.idea.create(idea);

  Future<Idea> updateIdea(Idea idea) => client.idea.update(idea);

  Future<Idea> setStatus(int id, String status) =>
      client.idea.setStatus(id, status);

  Future<Idea> upvote(int id, {required bool increment}) =>
      client.idea.upvote(id, increment);

  Future<bool> deleteIdea(int id) => client.idea.delete(id);

  Future<Idea> randomIdea() => client.idea.random();

  Future<int> seedSamples() => client.idea.seedSamples();
}
