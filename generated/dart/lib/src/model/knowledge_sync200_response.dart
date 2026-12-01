//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'knowledge_sync200_response.g.dart';

/// KnowledgeSync200Response
///
/// Properties:
/// * [folder] - The folder as resolved (its real path).
/// * [added] - Files read for the first time: { id, title, pages, chunks, path }.
/// * [changed] - Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }.
/// * [removed] - Files gone from the folder
/// * [same] - Files unchanged — not opened.
/// * [skipped] - Files left out and why: { path, why }.
/// * [embedded] 
/// * [made] - True when this sync made the base.
/// * [kb] - The base's status after the sync.
/// * [ms] 
@BuiltValue()
abstract class KnowledgeSync200Response implements Built<KnowledgeSync200Response, KnowledgeSync200ResponseBuilder> {
  /// The folder as resolved (its real path).
  @BuiltValueField(wireName: r'folder')
  String get folder;

  /// Files read for the first time: { id, title, pages, chunks, path }.
  @BuiltValueField(wireName: r'added')
  BuiltList<BuiltMap<String, JsonObject?>> get added;

  /// Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }.
  @BuiltValueField(wireName: r'changed')
  BuiltList<BuiltMap<String, JsonObject?>> get changed;

  /// Files gone from the folder
  @BuiltValueField(wireName: r'removed')
  BuiltList<String> get removed;

  /// Files unchanged — not opened.
  @BuiltValueField(wireName: r'same')
  int get same;

  /// Files left out and why: { path, why }.
  @BuiltValueField(wireName: r'skipped')
  BuiltList<BuiltMap<String, JsonObject?>>? get skipped;

  @BuiltValueField(wireName: r'embedded')
  int? get embedded;

  /// True when this sync made the base.
  @BuiltValueField(wireName: r'made')
  bool? get made;

  /// The base's status after the sync.
  @BuiltValueField(wireName: r'kb')
  BuiltMap<String, JsonObject?> get kb;

  @BuiltValueField(wireName: r'ms')
  int? get ms;

  KnowledgeSync200Response._();

  factory KnowledgeSync200Response([void updates(KnowledgeSync200ResponseBuilder b)]) = _$KnowledgeSync200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KnowledgeSync200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KnowledgeSync200Response> get serializer => _$KnowledgeSync200ResponseSerializer();
}

class _$KnowledgeSync200ResponseSerializer implements PrimitiveSerializer<KnowledgeSync200Response> {
  @override
  final Iterable<Type> types = const [KnowledgeSync200Response, _$KnowledgeSync200Response];

  @override
  final String wireName = r'KnowledgeSync200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KnowledgeSync200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'folder';
    yield serializers.serialize(
      object.folder,
      specifiedType: const FullType(String),
    );
    yield r'added';
    yield serializers.serialize(
      object.added,
      specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
    );
    yield r'changed';
    yield serializers.serialize(
      object.changed,
      specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
    );
    yield r'removed';
    yield serializers.serialize(
      object.removed,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'same';
    yield serializers.serialize(
      object.same,
      specifiedType: const FullType(int),
    );
    if (object.skipped != null) {
      yield r'skipped';
      yield serializers.serialize(
        object.skipped,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.embedded != null) {
      yield r'embedded';
      yield serializers.serialize(
        object.embedded,
        specifiedType: const FullType(int),
      );
    }
    if (object.made != null) {
      yield r'made';
      yield serializers.serialize(
        object.made,
        specifiedType: const FullType(bool),
      );
    }
    yield r'kb';
    yield serializers.serialize(
      object.kb,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    if (object.ms != null) {
      yield r'ms';
      yield serializers.serialize(
        object.ms,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KnowledgeSync200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KnowledgeSync200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'folder':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.folder = valueDes;
          break;
        case r'added':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>;
          result.added.replace(valueDes);
          break;
        case r'changed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>;
          result.changed.replace(valueDes);
          break;
        case r'removed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.removed.replace(valueDes);
          break;
        case r'same':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.same = valueDes;
          break;
        case r'skipped':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.skipped.replace(valueDes);
          break;
        case r'embedded':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.embedded = valueDes;
          break;
        case r'made':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.made = valueDes;
          break;
        case r'kb':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.kb.replace(valueDes);
          break;
        case r'ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.ms = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KnowledgeSync200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KnowledgeSync200ResponseBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


