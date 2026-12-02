//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_card_health_inner.g.dart';

/// KbCardHealthInner
///
/// Properties:
/// * [id] 
/// * [severity] 
/// * [label] 
/// * [value] 
/// * [action] 
@BuiltValue()
abstract class KbCardHealthInner implements Built<KbCardHealthInner, KbCardHealthInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'severity')
  KbCardHealthInnerSeverityEnum? get severity;
  // enum severityEnum {  ok,  info,  warn,  risk,  };

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'value')
  num? get value;

  @BuiltValueField(wireName: r'action')
  String? get action;

  KbCardHealthInner._();

  factory KbCardHealthInner([void updates(KbCardHealthInnerBuilder b)]) = _$KbCardHealthInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCardHealthInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCardHealthInner> get serializer => _$KbCardHealthInnerSerializer();
}

class _$KbCardHealthInnerSerializer implements PrimitiveSerializer<KbCardHealthInner> {
  @override
  final Iterable<Type> types = const [KbCardHealthInner, _$KbCardHealthInner];

  @override
  final String wireName = r'KbCardHealthInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCardHealthInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.severity != null) {
      yield r'severity';
      yield serializers.serialize(
        object.severity,
        specifiedType: const FullType(KbCardHealthInnerSeverityEnum),
      );
    }
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType(String),
      );
    }
    if (object.value != null) {
      yield r'value';
      yield serializers.serialize(
        object.value,
        specifiedType: const FullType(num),
      );
    }
    if (object.action != null) {
      yield r'action';
      yield serializers.serialize(
        object.action,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCardHealthInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCardHealthInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbCardHealthInnerSeverityEnum),
          ) as KbCardHealthInnerSeverityEnum?;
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
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.value = valueDes;
          break;
        case r'action':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.action = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCardHealthInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCardHealthInnerBuilder();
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


class KbCardHealthInnerSeverityEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ok')
  static const KbCardHealthInnerSeverityEnum ok = _$kbCardHealthInnerSeverityEnum_ok;
  @BuiltValueEnumConst(wireName: r'info')
  static const KbCardHealthInnerSeverityEnum info = _$kbCardHealthInnerSeverityEnum_info;
  @BuiltValueEnumConst(wireName: r'warn')
  static const KbCardHealthInnerSeverityEnum warn = _$kbCardHealthInnerSeverityEnum_warn;
  @BuiltValueEnumConst(wireName: r'risk')
  static const KbCardHealthInnerSeverityEnum risk = _$kbCardHealthInnerSeverityEnum_risk;

  static Serializer<KbCardHealthInnerSeverityEnum> get serializer => _$kbCardHealthInnerSeverityEnumSerializer;

  const KbCardHealthInnerSeverityEnum._(String name): super(name);

  static BuiltSet<KbCardHealthInnerSeverityEnum> get values => _$kbCardHealthInnerSeverityEnumValues;
  static KbCardHealthInnerSeverityEnum valueOf(String name) => _$kbCardHealthInnerSeverityEnumValueOf(name);
}

