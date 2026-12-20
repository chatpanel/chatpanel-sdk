//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_changes_plan_ask_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_changes_plan.g.dart';

/// KbChangesPlan
///
/// Properties:
/// * [ask] 
/// * [keep] 
@BuiltValue()
abstract class KbChangesPlan implements Built<KbChangesPlan, KbChangesPlanBuilder> {
  @BuiltValueField(wireName: r'ask')
  BuiltList<KbChangesPlanAskInner>? get ask;

  @BuiltValueField(wireName: r'keep')
  BuiltList<String>? get keep;

  KbChangesPlan._();

  factory KbChangesPlan([void updates(KbChangesPlanBuilder b)]) = _$KbChangesPlan;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesPlanBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChangesPlan> get serializer => _$KbChangesPlanSerializer();
}

class _$KbChangesPlanSerializer implements PrimitiveSerializer<KbChangesPlan> {
  @override
  final Iterable<Type> types = const [KbChangesPlan, _$KbChangesPlan];

  @override
  final String wireName = r'KbChangesPlan';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChangesPlan object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.ask != null) {
      yield r'ask';
      yield serializers.serialize(
        object.ask,
        specifiedType: const FullType(BuiltList, [FullType(KbChangesPlanAskInner)]),
      );
    }
    if (object.keep != null) {
      yield r'keep';
      yield serializers.serialize(
        object.keep,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChangesPlan object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbChangesPlanBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ask':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbChangesPlanAskInner)]),
          ) as BuiltList<KbChangesPlanAskInner>?;
          if (valueDes == null) continue;
          result.ask.replace(valueDes);
          break;
        case r'keep':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.keep.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbChangesPlan deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesPlanBuilder();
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


