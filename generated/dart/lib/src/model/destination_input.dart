//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/destination_input_models.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'destination_input.g.dart';

/// DestinationInput
///
/// Properties:
/// * [id] - Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes.
/// * [type] 
/// * [models] 
/// * [baseUrl] - api: required, http(s).
/// * [protocol] 
/// * [apiKey] - api: write-only. Leave out to keep the saved one (same address only).
/// * [agent] 
@BuiltValue()
abstract class DestinationInput implements Built<DestinationInput, DestinationInputBuilder> {
  /// Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes.
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'type')
  DestinationInputTypeEnum? get type;
  // enum typeEnum {  api,  agent,  };

  @BuiltValueField(wireName: r'models')
  DestinationInputModels? get models;

  /// api: required, http(s).
  @BuiltValueField(wireName: r'baseUrl')
  String? get baseUrl;

  @BuiltValueField(wireName: r'protocol')
  DestinationInputProtocolEnum? get protocol;
  // enum protocolEnum {  openai,  anthropic,  };

  /// api: write-only. Leave out to keep the saved one (same address only).
  @BuiltValueField(wireName: r'apiKey')
  String? get apiKey;

  @BuiltValueField(wireName: r'agent')
  String? get agent;

  DestinationInput._();

  factory DestinationInput([void updates(DestinationInputBuilder b)]) = _$DestinationInput;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DestinationInputBuilder b) => b
      ..type = DestinationInputTypeEnum.valueOf('api')
      ..protocol = DestinationInputProtocolEnum.valueOf('openai');

  @BuiltValueSerializer(custom: true)
  static Serializer<DestinationInput> get serializer => _$DestinationInputSerializer();
}

class _$DestinationInputSerializer implements PrimitiveSerializer<DestinationInput> {
  @override
  final Iterable<Type> types = const [DestinationInput, _$DestinationInput];

  @override
  final String wireName = r'DestinationInput';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DestinationInput object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(DestinationInputTypeEnum),
      );
    }
    if (object.models != null) {
      yield r'models';
      yield serializers.serialize(
        object.models,
        specifiedType: const FullType(DestinationInputModels),
      );
    }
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
        specifiedType: const FullType(DestinationInputProtocolEnum),
      );
    }
    if (object.apiKey != null) {
      yield r'apiKey';
      yield serializers.serialize(
        object.apiKey,
        specifiedType: const FullType(String),
      );
    }
    if (object.agent != null) {
      yield r'agent';
      yield serializers.serialize(
        object.agent,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DestinationInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DestinationInputBuilder result,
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
            specifiedType: const FullType.nullable(DestinationInputTypeEnum),
          ) as DestinationInputTypeEnum?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'models':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DestinationInputModels),
          ) as DestinationInputModels?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType.nullable(DestinationInputProtocolEnum),
          ) as DestinationInputProtocolEnum?;
          if (valueDes == null) continue;
          result.protocol = valueDes;
          break;
        case r'apiKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.apiKey = valueDes;
          break;
        case r'agent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.agent = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DestinationInput deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DestinationInputBuilder();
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


class DestinationInputTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'api')
  static const DestinationInputTypeEnum api = _$destinationInputTypeEnum_api;
  @BuiltValueEnumConst(wireName: r'agent')
  static const DestinationInputTypeEnum agent = _$destinationInputTypeEnum_agent;

  static Serializer<DestinationInputTypeEnum> get serializer => _$destinationInputTypeEnumSerializer;

  const DestinationInputTypeEnum._(String name): super(name);

  static BuiltSet<DestinationInputTypeEnum> get values => _$destinationInputTypeEnumValues;
  static DestinationInputTypeEnum valueOf(String name) => _$destinationInputTypeEnumValueOf(name);
}

class DestinationInputProtocolEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'openai')
  static const DestinationInputProtocolEnum openai = _$destinationInputProtocolEnum_openai;
  @BuiltValueEnumConst(wireName: r'anthropic')
  static const DestinationInputProtocolEnum anthropic = _$destinationInputProtocolEnum_anthropic;

  static Serializer<DestinationInputProtocolEnum> get serializer => _$destinationInputProtocolEnumSerializer;

  const DestinationInputProtocolEnum._(String name): super(name);

  static BuiltSet<DestinationInputProtocolEnum> get values => _$destinationInputProtocolEnumValues;
  static DestinationInputProtocolEnum valueOf(String name) => _$destinationInputProtocolEnumValueOf(name);
}

