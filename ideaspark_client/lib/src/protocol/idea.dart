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

abstract class Idea
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Idea._({
    this.id,
    required this.title,
    required this.summary,
    required this.category,
    required this.status,
    required this.tags,
    required this.authorName,
    int? votes,
    required this.createdAt,
    required this.updatedAt,
  }) : votes = votes ?? 0;

  factory Idea({
    int? id,
    required String title,
    required String summary,
    required String category,
    required String status,
    required List<String> tags,
    required String authorName,
    int? votes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _IdeaImpl;

  factory Idea.fromJson(Map<String, dynamic> jsonSerialization) {
    return Idea(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      category: jsonSerialization['category'] as String,
      status: jsonSerialization['status'] as String,
      tags: _iy225v7c.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      authorName: jsonSerialization['authorName'] as String,
      votes: jsonSerialization['votes'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String summary;

  String category;

  String status;

  List<String> tags;

  String authorName;

  int votes;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Idea]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Idea copyWith({
    int? id,
    String? title,
    String? summary,
    String? category,
    String? status,
    List<String>? tags,
    String? authorName,
    int? votes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Idea',
      if (id != null) 'id': id,
      'title': title,
      'summary': summary,
      'category': category,
      'status': status,
      'tags': tags.toJson(),
      'authorName': authorName,
      'votes': votes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Idea',
      if (id != null) 'id': id,
      'title': title,
      'summary': summary,
      'category': category,
      'status': status,
      'tags': tags.toJson(),
      'authorName': authorName,
      'votes': votes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IdeaImpl extends Idea {
  _IdeaImpl({
    int? id,
    required String title,
    required String summary,
    required String category,
    required String status,
    required List<String> tags,
    required String authorName,
    int? votes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         title: title,
         summary: summary,
         category: category,
         status: status,
         tags: tags,
         authorName: authorName,
         votes: votes,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Idea]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Idea copyWith({
    Object? id = _Undefined,
    String? title,
    String? summary,
    String? category,
    String? status,
    List<String>? tags,
    String? authorName,
    int? votes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Idea(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      category: category ?? this.category,
      status: status ?? this.status,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      authorName: authorName ?? this.authorName,
      votes: votes ?? this.votes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
