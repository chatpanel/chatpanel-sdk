//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_extract_result.dart';
import 'package:chatpanel/src/model/kb_reach.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_response.g.dart';

/// KbExtractResponse
///
/// Properties:
/// * [fields] 
/// * [report] - Counts only, no content: fields by state, values refused by reason, calls and time. With `filters.asOf`, `undated` names the documents relied on whose first day nobody stated. With `cases`, `casesLeft` names those time ran out on, field by field. `alike` pairs fields defined in the same words that are not declared `sameAs`.
/// * [reach] 
/// * [next] - The fields not reached, for the next call's `only`.
/// * [model] 
@BuiltValue()
abstract class KbExtractResponse implements Built<KbExtractResponse, KbExtractResponseBuilder> {
  @BuiltValueField(wireName: r'fields')
  BuiltList<KbExtractResult> get fields;

  /// Counts only, no content: fields by state, values refused by reason, calls and time. With `filters.asOf`, `undated` names the documents relied on whose first day nobody stated. With `cases`, `casesLeft` names those time ran out on, field by field. `alike` pairs fields defined in the same words that are not declared `sameAs`.
  @BuiltValueField(wireName: r'report')
  BuiltMap<String, JsonObject?> get report;

  @BuiltValueField(wireName: r'reach')
  KbReach? get reach;

  /// The fields not reached, for the next call's `only`.
  @BuiltValueField(wireName: r'next')
  BuiltList<String> get next;

  @BuiltValueField(wireName: r'model')
  String? get model;

  KbExtractResponse._();

  factory KbExtractResponse([void updates(KbExtractResponseBuilder b)]) = _$KbExtractResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractResponse> get serializer => _$KbExtractResponseSerializer();
}

class _$KbExtractResponseSerializer implements PrimitiveSerializer<KbExtractResponse> {
  @override
  final Iterable<Type> types = const [KbExtractResponse, _$KbExtractResponse];

  @override
  final String wireName = r'KbExtractResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fields';
    yield serializers.serialize(
      object.fields,
      specifiedType: const FullType(BuiltList, [FullType(KbExtractResult)]),
    );
    yield r'report';
    yield serializers.serialize(
      object.report,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    if (object.reach != null) {
      yield r'reach';
      yield serializers.serialize(
        object.reach,
        specifiedType: const FullType(KbReach),
      );
    }
    yield r'next';
    yield serializers.serialize(
      object.next,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbExtractResult)]),
          ) as BuiltList<KbExtractResult>;
          result.fields.replace(valueDes);
          break;
        case r'report':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.report.replace(valueDes);
          break;
        case r'reach':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbReach),
          ) as KbReach?;
          if (valueDes == null) continue;
          result.reach.replace(valueDes);
          break;
        case r'next':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.next.replace(valueDes);
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractResponseBuilder();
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


