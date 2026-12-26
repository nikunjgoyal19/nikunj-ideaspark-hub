/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:ideaspark_client/src/protocol/greetings/greeting.dart'
    as _idcp8c4e;
import 'package:ideaspark_client/src/protocol/idea.dart' as _iz9w9npy;
import 'package:ideaspark_client/src/protocol/idea_stats.dart' as _ipw9rp5m;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointIdea extends _isc.EndpointRef {
  EndpointIdea(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'idea';

  /// Lists ideas with optional filtering by [category], [status],
  /// case-insensitive [query], and [sort] (`newest`, `popular`, `title`).
  _ida.Future<List<_iz9w9npy.Idea>> list({
    String? category,
    String? status,
    String? query,
    String? sort,
  }) => caller.callServerEndpoint<List<_iz9w9npy.Idea>>(
    'idea',
    'list',
    {
      'category': category,
      'status': status,
      'query': query,
      'sort': sort,
    },
  );

  /// Fetches a single idea by [id].
  _ida.Future<_iz9w9npy.Idea> getById(int id) =>
      caller.callServerEndpoint<_iz9w9npy.Idea>(
        'idea',
        'getById',
        {'id': id},
      );

  /// Validates and creates a new idea in PostgreSQL.
  _ida.Future<_iz9w9npy.Idea> create(_iz9w9npy.Idea idea) =>
      caller.callServerEndpoint<_iz9w9npy.Idea>(
        'idea',
        'create',
        {'idea': idea},
      );

  /// Validates and updates an existing idea.
  _ida.Future<_iz9w9npy.Idea> update(_iz9w9npy.Idea idea) =>
      caller.callServerEndpoint<_iz9w9npy.Idea>(
        'idea',
        'update',
        {'idea': idea},
      );

  /// Transitions an idea's Kanban workflow [status].
  _ida.Future<_iz9w9npy.Idea> setStatus(
    int id,
    String status,
  ) => caller.callServerEndpoint<_iz9w9npy.Idea>(
    'idea',
    'setStatus',
    {
      'id': id,
      'status': status,
    },
  );

  /// Increments or decrements the aggregate vote count (floored at 0).
  _ida.Future<_iz9w9npy.Idea> upvote(
    int id,
    bool increment,
  ) => caller.callServerEndpoint<_iz9w9npy.Idea>(
    'idea',
    'upvote',
    {
      'id': id,
      'increment': increment,
    },
  );

  /// Deletes an idea by [id].
  _ida.Future<bool> delete(int id) => caller.callServerEndpoint<bool>(
    'idea',
    'delete',
    {'id': id},
  );

  /// Returns a random idea, automatically seeding sample ideas if empty.
  _ida.Future<_iz9w9npy.Idea> random() =>
      caller.callServerEndpoint<_iz9w9npy.Idea>(
        'idea',
        'random',
        {},
      );

  /// Idempotently seeds 8 curated starter hackathon ideas if the table is empty.
  _ida.Future<int> seedSamples() => caller.callServerEndpoint<int>(
    'idea',
    'seedSamples',
    {},
  );

  /// Computes live server-side KPI counts, distributions, and leaderboard.
  _ida.Future<_ipw9rp5m.IdeaStats> stats() =>
      caller.callServerEndpoint<_ipw9rp5m.IdeaStats>(
        'idea',
        'stats',
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_idcp8c4e.Greeting> hello(String name) =>
      caller.callServerEndpoint<_idcp8c4e.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointIdea idea = EndpointIdea(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'idea': idea,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
