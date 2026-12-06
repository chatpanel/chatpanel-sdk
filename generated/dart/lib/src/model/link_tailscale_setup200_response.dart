//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/link_status.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/tailscale_state.dart';
import 'package:built_value/json_object.dart';
import 'package:chatpanel/src/model/link_device.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'link_tailscale_setup200_response.g.dart';

/// LinkTailscaleSetup200Response
///
/// Properties:
/// * [enabled] 
/// * [route] 
/// * [relay] 
/// * [tunnel] 
/// * [problem] 
/// * [routes] 
/// * [setup] 
/// * [devices] 
/// * [pairing] - A phone code waiting to be scanned.
/// * [partnerPairing] - A partner code waiting to be used.
/// * [agentSessions] 
/// * [tailscale] 
@BuiltValue()
abstract class LinkTailscaleSetup200Response implements LinkStatus, Built<LinkTailscaleSetup200Response, LinkTailscaleSetup200ResponseBuilder> {
  @BuiltValueField(wireName: r'tailscale')
  TailscaleState? get tailscale;

  LinkTailscaleSetup200Response._();

  factory LinkTailscaleSetup200Response([void updates(LinkTailscaleSetup200ResponseBuilder b)]) = _$LinkTailscaleSetup200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LinkTailscaleSetup200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LinkTailscaleSetup200Response> get serializer => _$LinkTailscaleSetup200ResponseSerializer();
}

class _$LinkTailscaleSetup200ResponseSerializer implements PrimitiveSerializer<LinkTailscaleSetup200Response> {
  @override
  final Iterable<Type> types = const [LinkTailscaleSetup200Response, _$LinkTailscaleSetup200Response];

  @override
  final String wireName = r'LinkTailscaleSetup200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LinkTailscaleSetup200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.routes != null) {
      yield r'routes';
      yield serializers.serialize(
        object.routes,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.route != null) {
      yield r'route';
      yield serializers.serialize(
        object.route,
        specifiedType: const FullType(String),
      );
    }
    if (object.problem != null) {
      yield r'problem';
      yield serializers.serialize(
        object.problem,
        specifiedType: const FullType(String),
      );
    }
    if (object.partnerPairing != null) {
      yield r'partnerPairing';
      yield serializers.serialize(
        object.partnerPairing,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    yield r'devices';
    yield serializers.serialize(
      object.devices,
      specifiedType: const FullType(BuiltList, [FullType(LinkDevice)]),
    );
    if (object.pairing != null) {
      yield r'pairing';
      yield serializers.serialize(
        object.pairing,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.agentSessions != null) {
      yield r'agentSessions';
      yield serializers.serialize(
        object.agentSessions,
        specifiedType: const FullType(bool),
      );
    }
    if (object.relay != null) {
      yield r'relay';
      yield serializers.serialize(
        object.relay,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.setup != null) {
      yield r'setup';
      yield serializers.serialize(
        object.setup,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.tailscale != null) {
      yield r'tailscale';
      yield serializers.serialize(
        object.tailscale,
        specifiedType: const FullType(TailscaleState),
      );
    }
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    if (object.tunnel != null) {
      yield r'tunnel';
      yield serializers.serialize(
        object.tunnel,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LinkTailscaleSetup200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LinkTailscaleSetup200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'routes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.routes.replace(valueDes);
          break;
        case r'route':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.route = valueDes;
          break;
        case r'problem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.problem = valueDes;
          break;
        case r'partnerPairing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.partnerPairing.replace(valueDes);
          break;
        case r'devices':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(LinkDevice)]),
          ) as BuiltList<LinkDevice>;
          result.devices.replace(valueDes);
          break;
        case r'pairing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.pairing.replace(valueDes);
          break;
        case r'agentSessions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.agentSessions = valueDes;
          break;
        case r'relay':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.relay = valueDes;
          break;
        case r'setup':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.setup.replace(valueDes);
          break;
        case r'tailscale':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TailscaleState),
          ) as TailscaleState?;
          if (valueDes == null) continue;
          result.tailscale.replace(valueDes);
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'tunnel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.tunnel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LinkTailscaleSetup200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LinkTailscaleSetup200ResponseBuilder();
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


