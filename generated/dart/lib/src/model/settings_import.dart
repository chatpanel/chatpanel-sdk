//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/gateway_settings.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'settings_import.g.dart';

/// SettingsImport
///
/// Properties:
/// * [settings] - A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is.
/// * [gateway] 
@BuiltValue()
abstract class SettingsImport implements Built<SettingsImport, SettingsImportBuilder> {
  /// A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is.
  @BuiltValueField(wireName: r'settings')
  BuiltMap<String, JsonObject?>? get settings;

  @BuiltValueField(wireName: r'gateway')
  GatewaySettings? get gateway;

  SettingsImport._();

  factory SettingsImport([void updates(SettingsImportBuilder b)]) = _$SettingsImport;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SettingsImportBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SettingsImport> get serializer => _$SettingsImportSerializer();
}

class _$SettingsImportSerializer implements PrimitiveSerializer<SettingsImport> {
  @override
  final Iterable<Type> types = const [SettingsImport, _$SettingsImport];

  @override
  final String wireName = r'SettingsImport';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SettingsImport object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.settings != null) {
      yield r'settings';
      yield serializers.serialize(
        object.settings,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.gateway != null) {
      yield r'gateway';
      yield serializers.serialize(
        object.gateway,
        specifiedType: const FullType(GatewaySettings),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SettingsImport object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SettingsImportBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'settings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.settings.replace(valueDes);
          break;
        case r'gateway':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(GatewaySettings),
          ) as GatewaySettings?;
          if (valueDes == null) continue;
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
  SettingsImport deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SettingsImportBuilder();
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


