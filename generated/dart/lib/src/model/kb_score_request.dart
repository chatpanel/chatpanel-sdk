//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_extract_result.dart';
import 'package:chatpanel/src/model/kb_score.dart';
import 'package:chatpanel/src/model/kb_score_request_known_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_score_request.g.dart';

/// KbScoreRequest
///
/// Properties:
/// * [known] - The answers a person has checked, one entry a field.
/// * [fields] - What `knowledge.extract` returned.
/// * [before] 
@BuiltValue()
abstract class KbScoreRequest implements Built<KbScoreRequest, KbScoreRequestBuilder> {
  /// The answers a person has checked, one entry a field.
  @BuiltValueField(wireName: r'known')
  BuiltList<KbScoreRequestKnownInner> get known;

  /// What `knowledge.extract` returned.
  @BuiltValueField(wireName: r'fields')
  BuiltList<KbExtractResult> get fields;

  @BuiltValueField(wireName: r'before')
  KbScore? get before;

  KbScoreRequest._();

  factory KbScoreRequest([void updates(KbScoreRequestBuilder b)]) = _$KbScoreRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbScoreRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbScoreRequest> get serializer => _$KbScoreRequestSerializer();
}

class _$KbScoreRequestSerializer implements PrimitiveSerializer<KbScoreRequest> {
  @override
  final Iterable<Type> types = const [KbScoreRequest, _$KbScoreRequest];

  @override
  final String wireName = r'KbScoreRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbScoreRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'known';
    yield serializers.serialize(
      object.known,
      specifiedType: const FullType(BuiltList, [FullType(KbScoreRequestKnownInner)]),
    );
    yield r'fields';
    yield serializers.serialize(
      object.fields,
      specifiedType: const FullType(BuiltList, [FullType(KbExtractResult)]),
    );
    if (object.before != null) {
      yield r'before';
      yield serializers.serialize(
        object.before,
        specifiedType: const FullType(KbScore),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbScoreRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbScoreRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'known':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbScoreRequestKnownInner)]),
          ) as BuiltList<KbScoreRequestKnownInner>;
          result.known.replace(valueDes);
          break;
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbExtractResult)]),
          ) as BuiltList<KbExtractResult>;
          result.fields.replace(valueDes);
          break;
        case r'before':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbScore),
          ) as KbScore?;
          if (valueDes == null) continue;
          result.before.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbScoreRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbScoreRequestBuilder();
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


