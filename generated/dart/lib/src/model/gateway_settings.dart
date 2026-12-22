//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:chatpanel/src/model/restore_item.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'gateway_settings.g.dart';

/// GatewaySettings
///
/// Properties:
/// * [type] 
/// * [v] 
/// * [version] - The gateway that wrote it.
/// * [config] - A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is.
/// * [notCarried] 
@BuiltValue()
abstract class GatewaySettings implements Built<GatewaySettings, GatewaySettingsBuilder> {
  @BuiltValueField(wireName: r'type')
  GatewaySettingsTypeEnum get type;
  // enum typeEnum {  chatpanel-gateway-settings,  };

  @BuiltValueField(wireName: r'v')
  int? get v;

  /// The gateway that wrote it.
  @BuiltValueField(wireName: r'version')
  String? get version;

  /// A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is.
  @BuiltValueField(wireName: r'config')
  BuiltMap<String, JsonObject?> get config;

  @BuiltValueField(wireName: r'notCarried')
  BuiltList<RestoreItem>? get notCarried;

  GatewaySettings._();

  factory GatewaySettings([void updates(GatewaySettingsBuilder b)]) = _$GatewaySettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GatewaySettingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GatewaySettings> get serializer => _$GatewaySettingsSerializer();
}

class _$GatewaySettingsSerializer implements PrimitiveSerializer<GatewaySettings> {
  @override
  final Iterable<Type> types = const [GatewaySettings, _$GatewaySettings];

  @override
  final String wireName = r'GatewaySettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GatewaySettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(GatewaySettingsTypeEnum),
    );
    if (object.v != null) {
      yield r'v';
      yield serializers.serialize(
        object.v,
        specifiedType: const FullType(int),
      );
    }
    if (object.version != null) {
      yield r'version';
      yield serializers.serialize(
        object.version,
        specifiedType: const FullType(String),
      );
    }
    yield r'config';
    yield serializers.serialize(
      object.config,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    if (object.notCarried != null) {
      yield r'notCarried';
      yield serializers.serialize(
        object.notCarried,
        specifiedType: const FullType(BuiltList, [FullType(RestoreItem)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GatewaySettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GatewaySettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GatewaySettingsTypeEnum),
          ) as GatewaySettingsTypeEnum;
          result.type = valueDes;
          break;
        case r'v':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.v = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.version = valueDes;
          break;
        case r'config':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.config.replace(valueDes);
          break;
        case r'notCarried':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(RestoreItem)]),
          ) as BuiltList<RestoreItem>?;
          if (valueDes == null) continue;
          result.notCarried.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GatewaySettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GatewaySettingsBuilder();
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


class GatewaySettingsTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'chatpanel-gateway-settings')
  static const GatewaySettingsTypeEnum chatpanelGatewaySettings = _$gatewaySettingsTypeEnum_chatpanelGatewaySettings;

  static Serializer<GatewaySettingsTypeEnum> get serializer => _$gatewaySettingsTypeEnumSerializer;

  const GatewaySettingsTypeEnum._(String name): super(name);

  static BuiltSet<GatewaySettingsTypeEnum> get values => _$gatewaySettingsTypeEnumValues;
  static GatewaySettingsTypeEnum valueOf(String name) => _$gatewaySettingsTypeEnumValueOf(name);
}

