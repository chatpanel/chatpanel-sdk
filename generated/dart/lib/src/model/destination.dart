//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'destination.g.dart';

/// Where the gateway can send a turn — an API provider or a local CLI agent. The key is never returned.
///
/// Properties:
/// * [id] - Its name (\"Example AI\", \"claude\").
/// * [type] 
/// * [models] 
/// * [baseUrl] - api: the provider's base URL.
/// * [protocol] - api: the API shape it speaks.
/// * [hasKey] - api: a key is saved.
/// * [agent] - agent: the bridge agent that runs it.
/// * [service] - Set when an engine the Runtime started serves it.
/// * [fromEndpoint] - Made from a panel endpoint; deleting that endpoint removes it.
/// * [endpointId] 
@BuiltValue()
abstract class Destination implements Built<Destination, DestinationBuilder> {
  /// Its name (\"Example AI\", \"claude\").
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'type')
  DestinationTypeEnum get type;
  // enum typeEnum {  api,  agent,  };

  @BuiltValueField(wireName: r'models')
  BuiltList<String> get models;

  /// api: the provider's base URL.
  @BuiltValueField(wireName: r'baseUrl')
  String? get baseUrl;

  /// api: the API shape it speaks.
  @BuiltValueField(wireName: r'protocol')
  DestinationProtocolEnum? get protocol;
  // enum protocolEnum {  openai,  anthropic,  };

  /// api: a key is saved.
  @BuiltValueField(wireName: r'hasKey')
  bool? get hasKey;

  /// agent: the bridge agent that runs it.
  @BuiltValueField(wireName: r'agent')
  String? get agent;

  /// Set when an engine the Runtime started serves it.
  @BuiltValueField(wireName: r'service')
  String? get service;

  /// Made from a panel endpoint; deleting that endpoint removes it.
  @BuiltValueField(wireName: r'fromEndpoint')
  bool? get fromEndpoint;

  @BuiltValueField(wireName: r'endpointId')
  String? get endpointId;

  Destination._();

  factory Destination([void updates(DestinationBuilder b)]) = _$Destination;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DestinationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Destination> get serializer => _$DestinationSerializer();
}

class _$DestinationSerializer implements PrimitiveSerializer<Destination> {
  @override
  final Iterable<Type> types = const [Destination, _$Destination];

  @override
  final String wireName = r'Destination';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Destination object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(DestinationTypeEnum),
    );
    yield r'models';
    yield serializers.serialize(
      object.models,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.baseUrl != null) {
      yield r'baseUrl';
      yield serializers.serialize(
        object.baseUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.protocol != null) {
      yield r'protocol';
      yield serializers.serialize(
        object.protocol,
        specifiedType: const FullType(DestinationProtocolEnum),
      );
    }
    if (object.hasKey != null) {
      yield r'hasKey';
      yield serializers.serialize(
        object.hasKey,
        specifiedType: const FullType(bool),
      );
    }
    if (object.agent != null) {
      yield r'agent';
      yield serializers.serialize(
        object.agent,
        specifiedType: const FullType(String),
      );
    }
    if (object.service != null) {
      yield r'service';
      yield serializers.serialize(
        object.service,
        specifiedType: const FullType(String),
      );
    }
    if (object.fromEndpoint != null) {
      yield r'fromEndpoint';
      yield serializers.serialize(
        object.fromEndpoint,
        specifiedType: const FullType(bool),
      );
    }
    if (object.endpointId != null) {
      yield r'endpointId';
      yield serializers.serialize(
        object.endpointId,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Destination object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DestinationBuilder result,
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
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DestinationTypeEnum),
          ) as DestinationTypeEnum;
          result.type = valueDes;
          break;
        case r'models':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.models.replace(valueDes);
          break;
        case r'baseUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.baseUrl = valueDes;
          break;
        case r'protocol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DestinationProtocolEnum),
          ) as DestinationProtocolEnum?;
          if (valueDes == null) continue;
          result.protocol = valueDes;
          break;
        case r'hasKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.hasKey = valueDes;
          break;
        case r'agent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.agent = valueDes;
          break;
        case r'service':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.service = valueDes;
          break;
        case r'fromEndpoint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.fromEndpoint = valueDes;
          break;
        case r'endpointId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.endpointId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Destination deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DestinationBuilder();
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


class DestinationTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'api')
  static const DestinationTypeEnum api = _$destinationTypeEnum_api;
  @BuiltValueEnumConst(wireName: r'agent')
  static const DestinationTypeEnum agent = _$destinationTypeEnum_agent;

  static Serializer<DestinationTypeEnum> get serializer => _$destinationTypeEnumSerializer;

  const DestinationTypeEnum._(String name): super(name);

  static BuiltSet<DestinationTypeEnum> get values => _$destinationTypeEnumValues;
  static DestinationTypeEnum valueOf(String name) => _$destinationTypeEnumValueOf(name);
}

/// api: the API shape it speaks.
class DestinationProtocolEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'openai')
  static const DestinationProtocolEnum openai = _$destinationProtocolEnum_openai;
  @BuiltValueEnumConst(wireName: r'anthropic')
  static const DestinationProtocolEnum anthropic = _$destinationProtocolEnum_anthropic;

  static Serializer<DestinationProtocolEnum> get serializer => _$destinationProtocolEnumSerializer;

  const DestinationProtocolEnum._(String name): super(name);

  static BuiltSet<DestinationProtocolEnum> get values => _$destinationProtocolEnumValues;
  static DestinationProtocolEnum valueOf(String name) => _$destinationProtocolEnumValueOf(name);
}

