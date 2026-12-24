//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_reach_part.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_reach.g.dart';

/// With `cases` and a `model`: which parts of the documents the cases are under, settled from their titles before anything is looked up.
///
/// Properties:
/// * [others] - Parts set out for other cases only: not searched, and no value is taken from them.
/// * [sometimes] - Parts that hold on a condition: a value from one carries it in `when`.
@BuiltValue()
abstract class KbReach implements Built<KbReach, KbReachBuilder> {
  /// Parts set out for other cases only: not searched, and no value is taken from them.
  @BuiltValueField(wireName: r'others')
  BuiltList<KbReachPart> get others;

  /// Parts that hold on a condition: a value from one carries it in `when`.
  @BuiltValueField(wireName: r'sometimes')
  BuiltList<KbReachPart> get sometimes;

  KbReach._();

  factory KbReach([void updates(KbReachBuilder b)]) = _$KbReach;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbReachBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbReach> get serializer => _$KbReachSerializer();
}

class _$KbReachSerializer implements PrimitiveSerializer<KbReach> {
  @override
  final Iterable<Type> types = const [KbReach, _$KbReach];

  @override
  final String wireName = r'KbReach';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbReach object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'others';
    yield serializers.serialize(
      object.others,
      specifiedType: const FullType(BuiltList, [FullType(KbReachPart)]),
    );
    yield r'sometimes';
    yield serializers.serialize(
      object.sometimes,
      specifiedType: const FullType(BuiltList, [FullType(KbReachPart)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbReach object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbReachBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'others':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbReachPart)]),
          ) as BuiltList<KbReachPart>;
          result.others.replace(valueDes);
          break;
        case r'sometimes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbReachPart)]),
          ) as BuiltList<KbReachPart>;
          result.sometimes.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbReach deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbReachBuilder();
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


