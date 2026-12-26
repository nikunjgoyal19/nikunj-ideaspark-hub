/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:ideaspark_client/src/protocol/idea.dart' as _iz9w9npy;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'idea.dart' as _imk6klpb;
import 'idea_exception.dart' as _ifeh5df9;
import 'idea_stats.dart' as _ivu2c00a;
export 'greetings/greeting.dart';
export 'idea.dart';
export 'idea_exception.dart';
export 'idea_stats.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_imk6klpb.Idea>,
          _isc.getType<_ifeh5df9.IdeaException>,
          _isc.getType<_ivu2c00a.IdeaStats>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_imk6klpb.Idea?>,
          _isc.getType<_ifeh5df9.IdeaException?>,
          _isc.getType<_ivu2c00a.IdeaStats?>,
          _isc.getType<List<String>>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_imk6klpb.Idea>>,
          _isc.getType<List<_iz9w9npy.Idea>>,
        ],
        modules: const [],
        classNames: const [
          'Greeting',
          'Idea',
          'IdeaException',
          'IdeaStats',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _imk6klpb.Idea) {
      return _imk6klpb.Idea.fromJson(data) as T;
    }
    if (t == _ifeh5df9.IdeaException) {
      return _ifeh5df9.IdeaException.fromJson(data) as T;
    }
    if (t == _ivu2c00a.IdeaStats) {
      return _ivu2c00a.IdeaStats.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imk6klpb.Idea?>()) {
      return (data != null ? _imk6klpb.Idea.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifeh5df9.IdeaException?>()) {
      return (data != null ? _ifeh5df9.IdeaException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivu2c00a.IdeaStats?>()) {
      return (data != null ? _ivu2c00a.IdeaStats.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_imk6klpb.Idea>) {
      return (data as List).map((e) => deserialize<_imk6klpb.Idea>(e)).toList()
          as T;
    }
    if (t == List<_iz9w9npy.Idea>) {
      return (data as List).map((e) => deserialize<_iz9w9npy.Idea>(e)).toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _imk6klpb.Idea => 'Idea',
      _ifeh5df9.IdeaException => 'IdeaException',
      _ivu2c00a.IdeaStats => 'IdeaStats',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('ideaspark.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _imk6klpb.Idea():
        return 'Idea';
      case _ifeh5df9.IdeaException():
        return 'IdeaException';
      case _ivu2c00a.IdeaStats():
        return 'IdeaStats';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Idea') {
      return deserialize<_imk6klpb.Idea>(data['data']);
    }
    if (dataClassName == 'IdeaException') {
      return deserialize<_ifeh5df9.IdeaException>(data['data']);
    }
    if (dataClassName == 'IdeaStats') {
      return deserialize<_ivu2c00a.IdeaStats>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'ideaspark';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
