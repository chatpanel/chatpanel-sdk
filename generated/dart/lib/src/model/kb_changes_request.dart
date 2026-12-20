//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_changes_request_since.dart';
import 'package:chatpanel/src/model/kb_run.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_extract_result.dart';
import 'package:chatpanel/src/model/kb_extract_field.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_changes_request.g.dart';

/// KbChangesRequest
///
/// Properties:
/// * [since] 
/// * [docs] - Only these documents, whenever they were added.
/// * [limit] - Statements listed per document and kind; `more` counts the rest.
/// * [schema] - The schema as it is now.
/// * [fields] 
/// * [before] 
/// * [answers] - A new run, to compare with `before.answers`.
@BuiltValue()
abstract class KbChangesRequest implements Built<KbChangesRequest, KbChangesRequestBuilder> {
  @BuiltValueField(wireName: r'since')
  KbChangesRequestSince? get since;

  /// Only these documents, whenever they were added.
  @BuiltValueField(wireName: r'docs')
  BuiltList<String>? get docs;

  /// Statements listed per document and kind; `more` counts the rest.
  @BuiltValueField(wireName: r'limit')
  int? get limit;

  /// The schema as it is now.
  @BuiltValueField(wireName: r'schema')
  BuiltMap<String, JsonObject?>? get schema;

  @BuiltValueField(wireName: r'fields')
  BuiltList<KbExtractField>? get fields;

  @BuiltValueField(wireName: r'before')
  KbRun? get before;

  /// A new run, to compare with `before.answers`.
  @BuiltValueField(wireName: r'answers')
  BuiltList<KbExtractResult>? get answers;

  KbChangesRequest._();

  factory KbChangesRequest([void updates(KbChangesRequestBuilder b)]) = _$KbChangesRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesRequestBuilder b) => b
      ..limit = 50;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChangesRequest> get serializer => _$KbChangesRequestSerializer();
}

class _$KbChangesRequestSerializer implements PrimitiveSerializer<KbChangesRequest> {
  @override
  final Iterable<Type> types = const [KbChangesRequest, _$KbChangesRequest];

  @override
  final String wireName = r'KbChangesRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChangesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.since != null) {
      yield r'since';
      yield serializers.serialize(
        object.since,
        specifiedType: const FullType(KbChangesRequestSince),
      );
    }
    if (object.docs != null) {
      yield r'docs';
      yield serializers.serialize(
        object.docs,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.limit != null) {
      yield r'limit';
      yield serializers.serialize(
        object.limit,
        specifiedType: const FullType(int),
      );
    }
    if (object.schema != null) {
      yield r'schema';
      yield serializers.serialize(
        object.schema,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.fields != null) {
      yield r'fields';
      yield serializers.serialize(
        object.fields,
        specifiedType: const FullType(BuiltList, [FullType(KbExtractField)]),
      );
    }
    if (object.before != null) {
      yield r'before';
      yield serializers.serialize(
        object.before,
        specifiedType: const FullType(KbRun),
      );
    }
    if (object.answers != null) {
      yield r'answers';
      yield serializers.serialize(
        object.answers,
        specifiedType: const FullType(BuiltList, [FullType(KbExtractResult)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChangesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbChangesRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'since':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbChangesRequestSince),
          ) as KbChangesRequestSince?;
          if (valueDes == null) continue;
          result.since.replace(valueDes);
          break;
        case r'docs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.docs.replace(valueDes);
          break;
        case r'limit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.limit = valueDes;
          break;
        case r'schema':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.schema.replace(valueDes);
          break;
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbExtractField)]),
          ) as BuiltList<KbExtractField>?;
          if (valueDes == null) continue;
          result.fields.replace(valueDes);
          break;
        case r'before':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbRun),
          ) as KbRun?;
          if (valueDes == null) continue;
          result.before.replace(valueDes);
          break;
        case r'answers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbExtractResult)]),
          ) as BuiltList<KbExtractResult>?;
          if (valueDes == null) continue;
          result.answers.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbChangesRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesRequestBuilder();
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


