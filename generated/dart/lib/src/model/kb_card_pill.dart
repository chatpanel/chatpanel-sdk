//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_card_pill.g.dart';

/// KbCardPill
///
/// Properties:
/// * [severity] 
/// * [label] 
@BuiltValue()
abstract class KbCardPill implements Built<KbCardPill, KbCardPillBuilder> {
  @BuiltValueField(wireName: r'severity')
  String? get severity;

  @BuiltValueField(wireName: r'label')
  String? get label;

  KbCardPill._();

  factory KbCardPill([void updates(KbCardPillBuilder b)]) = _$KbCardPill;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCardPillBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCardPill> get serializer => _$KbCardPillSerializer();
}

class _$KbCardPillSerializer implements PrimitiveSerializer<KbCardPill> {
  @override
  final Iterable<Type> types = const [KbCardPill, _$KbCardPill];

  @override
  final String wireName = r'KbCardPill';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCardPill object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.severity != null) {
      yield r'severity';
      yield serializers.serialize(
        object.severity,
        specifiedType: const FullType(String),
      );
    }
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCardPill object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCardPillBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.severity = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCardPill deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCardPillBuilder();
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


