//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_changes_plan_ask_inner.g.dart';

/// KbChangesPlanAskInner
///
/// Properties:
/// * [id] 
/// * [why] 
@BuiltValue()
abstract class KbChangesPlanAskInner implements Built<KbChangesPlanAskInner, KbChangesPlanAskInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'why')
  String get why;

  KbChangesPlanAskInner._();

  factory KbChangesPlanAskInner([void updates(KbChangesPlanAskInnerBuilder b)]) = _$KbChangesPlanAskInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesPlanAskInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChangesPlanAskInner> get serializer => _$KbChangesPlanAskInnerSerializer();
}

class _$KbChangesPlanAskInnerSerializer implements PrimitiveSerializer<KbChangesPlanAskInner> {
  @override
  final Iterable<Type> types = const [KbChangesPlanAskInner, _$KbChangesPlanAskInner];

  @override
  final String wireName = r'KbChangesPlanAskInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChangesPlanAskInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'why';
    yield serializers.serialize(
      object.why,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChangesPlanAskInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbChangesPlanAskInnerBuilder result,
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
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.why = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbChangesPlanAskInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesPlanAskInnerBuilder();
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


