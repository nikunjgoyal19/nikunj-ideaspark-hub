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
import 'package:ideaspark_server/src/generated/idea.dart' as _is3k47lv;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/idea_endpoint.dart' as _iwv078es;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'idea': _iwv078es.IdeaEndpoint()
        ..initialize(
          server,
          'idea',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['idea'] = _is.EndpointConnector(
      name: 'idea',
      endpoint: endpoints['idea']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sort': _is.ParameterDescription(
              name: 'sort',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['idea'] as _iwv078es.IdeaEndpoint).list(
                session,
                category: params['category'],
                status: params['status'],
                query: params['query'],
                sort: params['sort'],
              ),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['idea'] as _iwv078es.IdeaEndpoint).getById(
                session,
                params['id'],
              ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'idea': _is.ParameterDescription(
              name: 'idea',
              type: _is.getType<_is3k47lv.Idea>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['idea'] as _iwv078es.IdeaEndpoint).create(
                session,
                params['idea'],
              ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'idea': _is.ParameterDescription(
              name: 'idea',
              type: _is.getType<_is3k47lv.Idea>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['idea'] as _iwv078es.IdeaEndpoint).update(
                session,
                params['idea'],
              ),
        ),
        'setStatus': _is.MethodConnector(
          name: 'setStatus',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['idea'] as _iwv078es.IdeaEndpoint).setStatus(
                    session,
                    params['id'],
                    params['status'],
                  ),
        ),
        'upvote': _is.MethodConnector(
          name: 'upvote',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'increment': _is.ParameterDescription(
              name: 'increment',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['idea'] as _iwv078es.IdeaEndpoint).upvote(
                session,
                params['id'],
                params['increment'],
              ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['idea'] as _iwv078es.IdeaEndpoint).delete(
                session,
                params['id'],
              ),
        ),
        'random': _is.MethodConnector(
          name: 'random',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['idea'] as _iwv078es.IdeaEndpoint).random(session),
        ),
        'seedSamples': _is.MethodConnector(
          name: 'seedSamples',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['idea'] as _iwv078es.IdeaEndpoint)
                  .seedSamples(session),
        ),
        'stats': _is.MethodConnector(
          name: 'stats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['idea'] as _iwv078es.IdeaEndpoint).stats(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
