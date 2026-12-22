//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/gateway_settings.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'settings_export.g.dart';

/// SettingsExport
///
/// Properties:
/// * [ok] 
/// * [settings] - A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is.
/// * [gateway] 
@BuiltValue()
abstract class SettingsExport implements Built<SettingsExport, SettingsExportBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  /// A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is.
  @BuiltValueField(wireName: r'settings')
  BuiltMap<String, JsonObject?> get settings;

  @BuiltValueField(wireName: r'gateway')
  GatewaySettings get gateway;

  SettingsExport._();

  factory SettingsExport([void updates(SettingsExportBuilder b)]) = _$SettingsExport;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SettingsExportBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SettingsExport> get serializer => _$SettingsExportSerializer();
}

class _$SettingsExportSerializer implements PrimitiveSerializer<SettingsExport> {
  @override
  final Iterable<Type> types = const [SettingsExport, _$SettingsExport];

  @override
  final String wireName = r'SettingsExport';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SettingsExport object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'settings';
    yield serializers.serialize(
      object.settings,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'gateway';
    yield serializers.serialize(
      object.gateway,
      specifiedType: const FullType(GatewaySettings),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SettingsExport object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SettingsExportBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        case r'settings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.settings.replace(valueDes);
          break;
        case r'gateway':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GatewaySettings),
          ) as GatewaySettings;
          result.gateway = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SettingsExport deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SettingsExportBuilder();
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


