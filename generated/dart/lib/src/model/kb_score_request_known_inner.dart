//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_known_value.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_score_request_known_inner.g.dart';

/// KbScoreRequestKnownInner
///
/// Properties:
/// * [id] 
/// * [values] - Every value the documents state; `[]` when they state none.
/// * [not] - Values looked at and found wrong.
@BuiltValue()
abstract class KbScoreRequestKnownInner implements Built<KbScoreRequestKnownInner, KbScoreRequestKnownInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Every value the documents state; `[]` when they state none.
  @BuiltValueField(wireName: r'values')
  BuiltList<KbKnownValue>? get values;

  /// Values looked at and found wrong.
  @BuiltValueField(wireName: r'not')
  BuiltList<KbKnownValue>? get not;

  KbScoreRequestKnownInner._();

  factory KbScoreRequestKnownInner([void updates(KbScoreRequestKnownInnerBuilder b)]) = _$KbScoreRequestKnownInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbScoreRequestKnownInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbScoreRequestKnownInner> get serializer => _$KbScoreRequestKnownInnerSerializer();
}

class _$KbScoreRequestKnownInnerSerializer implements PrimitiveSerializer<KbScoreRequestKnownInner> {
  @override
  final Iterable<Type> types = const [KbScoreRequestKnownInner, _$KbScoreRequestKnownInner];

  @override
  final String wireName = r'KbScoreRequestKnownInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbScoreRequestKnownInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.values != null) {
      yield r'values';
      yield serializers.serialize(
        object.values,
        specifiedType: const FullType(BuiltList, [FullType(KbKnownValue)]),
      );
    }
    if (object.not != null) {
      yield r'not';
      yield serializers.serialize(
        object.not,
        specifiedType: const FullType(BuiltList, [FullType(KbKnownValue)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbScoreRequestKnownInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbScoreRequestKnownInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'values':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbKnownValue)]),
          ) as BuiltList<KbKnownValue>?;
          if (valueDes == null) continue;
          result.values.replace(valueDes);
          break;
        case r'not':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbKnownValue)]),
          ) as BuiltList<KbKnownValue>?;
          if (valueDes == null) continue;
          result.not.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbScoreRequestKnownInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbScoreRequestKnownInnerBuilder();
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


