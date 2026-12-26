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
import 'package:ideaspark_client/src/protocol/protocol.dart' as _iy225v7c;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'idea.dart' as _imk6klpb;

abstract class IdeaStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IdeaStats._({
    required this.totalIdeas,
    required this.totalVotes,
    required this.shortlistedCount,
    required this.buildingCount,
    required this.shippedCount,
    required this.categoryCounts,
    required this.statusCounts,
    required this.topIdeas,
  });

  factory IdeaStats({
    required int totalIdeas,
    required int totalVotes,
    required int shortlistedCount,
    required int buildingCount,
    required int shippedCount,
    required Map<String, int> categoryCounts,
    required Map<String, int> statusCounts,
    required List<_imk6klpb.Idea> topIdeas,
  }) = _IdeaStatsImpl;

  factory IdeaStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return IdeaStats(
      totalIdeas: jsonSerialization['totalIdeas'] as int,
      totalVotes: jsonSerialization['totalVotes'] as int,
      shortlistedCount: jsonSerialization['shortlistedCount'] as int,
      buildingCount: jsonSerialization['buildingCount'] as int,
      shippedCount: jsonSerialization['shippedCount'] as int,
      categoryCounts: _iy225v7c.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['categoryCounts'],
      ),
      statusCounts: _iy225v7c.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['statusCounts'],
      ),
      topIdeas: _iy225v7c.Protocol().deserialize<List<_imk6klpb.Idea>>(
        jsonSerialization['topIdeas'],
      ),
    );
  }

  int totalIdeas;

  int totalVotes;

  int shortlistedCount;

  int buildingCount;

  int shippedCount;

  Map<String, int> categoryCounts;

  Map<String, int> statusCounts;

  List<_imk6klpb.Idea> topIdeas;

  /// Returns a shallow copy of this [IdeaStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IdeaStats copyWith({
    int? totalIdeas,
    int? totalVotes,
    int? shortlistedCount,
    int? buildingCount,
    int? shippedCount,
    Map<String, int>? categoryCounts,
    Map<String, int>? statusCounts,
    List<_imk6klpb.Idea>? topIdeas,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IdeaStats',
      'totalIdeas': totalIdeas,
      'totalVotes': totalVotes,
      'shortlistedCount': shortlistedCount,
      'buildingCount': buildingCount,
      'shippedCount': shippedCount,
      'categoryCounts': categoryCounts.toJson(),
      'statusCounts': statusCounts.toJson(),
      'topIdeas': topIdeas.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IdeaStats',
      'totalIdeas': totalIdeas,
      'totalVotes': totalVotes,
      'shortlistedCount': shortlistedCount,
      'buildingCount': buildingCount,
      'shippedCount': shippedCount,
      'categoryCounts': categoryCounts.toJson(),
      'statusCounts': statusCounts.toJson(),
      'topIdeas': topIdeas.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _IdeaStatsImpl extends IdeaStats {
  _IdeaStatsImpl({
    required int totalIdeas,
    required int totalVotes,
    required int shortlistedCount,
    required int buildingCount,
    required int shippedCount,
    required Map<String, int> categoryCounts,
    required Map<String, int> statusCounts,
    required List<_imk6klpb.Idea> topIdeas,
  }) : super._(
         totalIdeas: totalIdeas,
         totalVotes: totalVotes,
         shortlistedCount: shortlistedCount,
         buildingCount: buildingCount,
         shippedCount: shippedCount,
         categoryCounts: categoryCounts,
         statusCounts: statusCounts,
         topIdeas: topIdeas,
       );

  /// Returns a shallow copy of this [IdeaStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IdeaStats copyWith({
    int? totalIdeas,
    int? totalVotes,
    int? shortlistedCount,
    int? buildingCount,
    int? shippedCount,
    Map<String, int>? categoryCounts,
    Map<String, int>? statusCounts,
    List<_imk6klpb.Idea>? topIdeas,
  }) {
    return IdeaStats(
      totalIdeas: totalIdeas ?? this.totalIdeas,
      totalVotes: totalVotes ?? this.totalVotes,
      shortlistedCount: shortlistedCount ?? this.shortlistedCount,
      buildingCount: buildingCount ?? this.buildingCount,
      shippedCount: shippedCount ?? this.shippedCount,
      categoryCounts:
          categoryCounts ??
          this.categoryCounts.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      statusCounts:
          statusCounts ??
          this.statusCounts.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      topIdeas: topIdeas ?? this.topIdeas.map((e0) => e0.copyWith()).toList(),
    );
  }
}
