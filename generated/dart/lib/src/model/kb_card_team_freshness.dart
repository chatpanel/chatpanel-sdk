//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_card_team_freshness.g.dart';

/// KbCardTeamFreshness
///
/// Properties:
/// * [state] 
/// * [label] 
@BuiltValue()
abstract class KbCardTeamFreshness implements Built<KbCardTeamFreshness, KbCardTeamFreshnessBuilder> {
  @BuiltValueField(wireName: r'state')
  KbCardTeamFreshnessStateEnum? get state;
  // enum stateEnum {  current,  updating,  behind,  offline,  never,  };

  @BuiltValueField(wireName: r'label')
  String? get label;

  KbCardTeamFreshness._();

  factory KbCardTeamFreshness([void updates(KbCardTeamFreshnessBuilder b)]) = _$KbCardTeamFreshness;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCardTeamFreshnessBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCardTeamFreshness> get serializer => _$KbCardTeamFreshnessSerializer();
}

class _$KbCardTeamFreshnessSerializer implements PrimitiveSerializer<KbCardTeamFreshness> {
  @override
  final Iterable<Type> types = const [KbCardTeamFreshness, _$KbCardTeamFreshness];

  @override
  final String wireName = r'KbCardTeamFreshness';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCardTeamFreshness object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.state != null) {
      yield r'state';
      yield serializers.serialize(
        object.state,
        specifiedType: const FullType(KbCardTeamFreshnessStateEnum),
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
    KbCardTeamFreshness object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCardTeamFreshnessBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbCardTeamFreshnessStateEnum),
          ) as KbCardTeamFreshnessStateEnum?;
          if (valueDes == null) continue;
          result.state = valueDes;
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
  KbCardTeamFreshness deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCardTeamFreshnessBuilder();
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


class KbCardTeamFreshnessStateEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'current')
  static const KbCardTeamFreshnessStateEnum current = _$kbCardTeamFreshnessStateEnum_current;
  @BuiltValueEnumConst(wireName: r'updating')
  static const KbCardTeamFreshnessStateEnum updating = _$kbCardTeamFreshnessStateEnum_updating;
  @BuiltValueEnumConst(wireName: r'behind')
  static const KbCardTeamFreshnessStateEnum behind = _$kbCardTeamFreshnessStateEnum_behind;
  @BuiltValueEnumConst(wireName: r'offline')
  static const KbCardTeamFreshnessStateEnum offline = _$kbCardTeamFreshnessStateEnum_offline;
  @BuiltValueEnumConst(wireName: r'never')
  static const KbCardTeamFreshnessStateEnum never = _$kbCardTeamFreshnessStateEnum_never;

  static Serializer<KbCardTeamFreshnessStateEnum> get serializer => _$kbCardTeamFreshnessStateEnumSerializer;

  const KbCardTeamFreshnessStateEnum._(String name): super(name);

  static BuiltSet<KbCardTeamFreshnessStateEnum> get values => _$kbCardTeamFreshnessStateEnumValues;
  static KbCardTeamFreshnessStateEnum valueOf(String name) => _$kbCardTeamFreshnessStateEnumValueOf(name);
}

