//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_standing.g.dart';

/// Whether a document holds today, since when, and what that rests on.
///
/// Properties:
/// * [state] - Only `in_force` is read by a search that asks for nothing else.
/// * [from] 
/// * [to] - The first day it no longer holds.
/// * [dated] - False: nobody stated its first day. It is read, and it is not proof.
/// * [basis] 
/// * [by] - The document that replaced it.
/// * [why] 
@BuiltValue()
abstract class KbStanding implements Built<KbStanding, KbStandingBuilder> {
  /// Only `in_force` is read by a search that asks for nothing else.
  @BuiltValueField(wireName: r'state')
  KbStandingStateEnum get state;
  // enum stateEnum {  in_force,  replaced,  ended,  not_yet,  proposed,  excluded,  };

  @BuiltValueField(wireName: r'from')
  Date? get from;

  /// The first day it no longer holds.
  @BuiltValueField(wireName: r'to')
  Date? get to;

  /// False: nobody stated its first day. It is read, and it is not proof.
  @BuiltValueField(wireName: r'dated')
  bool get dated;

  @BuiltValueField(wireName: r'basis')
  String? get basis;

  /// The document that replaced it.
  @BuiltValueField(wireName: r'by')
  String? get by;

  @BuiltValueField(wireName: r'why')
  String? get why;

  KbStanding._();

  factory KbStanding([void updates(KbStandingBuilder b)]) = _$KbStanding;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbStandingBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbStanding> get serializer => _$KbStandingSerializer();
}

class _$KbStandingSerializer implements PrimitiveSerializer<KbStanding> {
  @override
  final Iterable<Type> types = const [KbStanding, _$KbStanding];

  @override
  final String wireName = r'KbStanding';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbStanding object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'state';
    yield serializers.serialize(
      object.state,
      specifiedType: const FullType(KbStandingStateEnum),
    );
    if (object.from != null) {
      yield r'from';
      yield serializers.serialize(
        object.from,
        specifiedType: const FullType(Date),
      );
    }
    if (object.to != null) {
      yield r'to';
      yield serializers.serialize(
        object.to,
        specifiedType: const FullType(Date),
      );
    }
    yield r'dated';
    yield serializers.serialize(
      object.dated,
      specifiedType: const FullType(bool),
    );
    if (object.basis != null) {
      yield r'basis';
      yield serializers.serialize(
        object.basis,
        specifiedType: const FullType(String),
      );
    }
    if (object.by != null) {
      yield r'by';
      yield serializers.serialize(
        object.by,
        specifiedType: const FullType(String),
      );
    }
    if (object.why != null) {
      yield r'why';
      yield serializers.serialize(
        object.why,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbStanding object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbStandingBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbStandingStateEnum),
          ) as KbStandingStateEnum;
          result.state = valueDes;
          break;
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.from = valueDes;
          break;
        case r'to':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.to = valueDes;
          break;
        case r'dated':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.dated = valueDes;
          break;
        case r'basis':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.basis = valueDes;
          break;
        case r'by':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.by = valueDes;
          break;
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
  KbStanding deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbStandingBuilder();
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


/// Only `in_force` is read by a search that asks for nothing else.
class KbStandingStateEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'in_force')
  static const KbStandingStateEnum inForce = _$kbStandingStateEnum_inForce;
  @BuiltValueEnumConst(wireName: r'replaced')
  static const KbStandingStateEnum replaced = _$kbStandingStateEnum_replaced;
  @BuiltValueEnumConst(wireName: r'ended')
  static const KbStandingStateEnum ended = _$kbStandingStateEnum_ended;
  @BuiltValueEnumConst(wireName: r'not_yet')
  static const KbStandingStateEnum notYet = _$kbStandingStateEnum_notYet;
  @BuiltValueEnumConst(wireName: r'proposed')
  static const KbStandingStateEnum proposed = _$kbStandingStateEnum_proposed;
  @BuiltValueEnumConst(wireName: r'excluded')
  static const KbStandingStateEnum excluded = _$kbStandingStateEnum_excluded;

  static Serializer<KbStandingStateEnum> get serializer => _$kbStandingStateEnumSerializer;

  const KbStandingStateEnum._(String name): super(name);

  static BuiltSet<KbStandingStateEnum> get values => _$kbStandingStateEnumValues;
  static KbStandingStateEnum valueOf(String name) => _$kbStandingStateEnumValueOf(name);
}

