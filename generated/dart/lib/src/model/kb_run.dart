//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_extract_result.dart';
import 'package:chatpanel/src/model/kb_extract_field.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_run.g.dart';

/// A run of `extract`: the schema it asked and the `fields` it returned.
///
/// Properties:
/// * [schema] 
/// * [fields] 
/// * [answers] 
@BuiltValue()
abstract class KbRun implements Built<KbRun, KbRunBuilder> {
  @BuiltValueField(wireName: r'schema')
  BuiltMap<String, JsonObject?>? get schema;

  @BuiltValueField(wireName: r'fields')
  BuiltList<KbExtractField>? get fields;

  @BuiltValueField(wireName: r'answers')
  BuiltList<KbExtractResult>? get answers;

  KbRun._();

  factory KbRun([void updates(KbRunBuilder b)]) = _$KbRun;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbRunBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbRun> get serializer => _$KbRunSerializer();
}

class _$KbRunSerializer implements PrimitiveSerializer<KbRun> {
  @override
  final Iterable<Type> types = const [KbRun, _$KbRun];

  @override
  final String wireName = r'KbRun';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbRun object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    KbRun object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbRunBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
  KbRun deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbRunBuilder();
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


