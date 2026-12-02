//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_provider_list_providers_inner.g.dart';

/// ContextProviderListProvidersInner
///
/// Properties:
/// * [id] 
/// * [kind] 
/// * [type] 
/// * [source_] - What to put in `sources`.
/// * [name] 
/// * [configured] 
/// * [enabled] 
/// * [remote] 
/// * [host] 
/// * [hasKey] 
/// * [hasToken] 
/// * [trusted] 
@BuiltValue()
abstract class ContextProviderListProvidersInner implements Built<ContextProviderListProvidersInner, ContextProviderListProvidersInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'kind')
  ContextProviderListProvidersInnerKindEnum? get kind;
  // enum kindEnum {  bedrock,  gateway,  bucket,  };

  @BuiltValueField(wireName: r'type')
  String get type;

  /// What to put in `sources`.
  @BuiltValueField(wireName: r'source')
  String? get source_;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'configured')
  bool? get configured;

  @BuiltValueField(wireName: r'enabled')
  bool? get enabled;

  @BuiltValueField(wireName: r'remote')
  bool? get remote;

  @BuiltValueField(wireName: r'host')
  String? get host;

  @BuiltValueField(wireName: r'hasKey')
  bool? get hasKey;

  @BuiltValueField(wireName: r'hasToken')
  bool? get hasToken;

  @BuiltValueField(wireName: r'trusted')
  bool? get trusted;

  ContextProviderListProvidersInner._();

  factory ContextProviderListProvidersInner([void updates(ContextProviderListProvidersInnerBuilder b)]) = _$ContextProviderListProvidersInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextProviderListProvidersInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextProviderListProvidersInner> get serializer => _$ContextProviderListProvidersInnerSerializer();
}

class _$ContextProviderListProvidersInnerSerializer implements PrimitiveSerializer<ContextProviderListProvidersInner> {
  @override
  final Iterable<Type> types = const [ContextProviderListProvidersInner, _$ContextProviderListProvidersInner];

  @override
  final String wireName = r'ContextProviderListProvidersInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextProviderListProvidersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.kind != null) {
      yield r'kind';
      yield serializers.serialize(
        object.kind,
        specifiedType: const FullType(ContextProviderListProvidersInnerKindEnum),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    if (object.source_ != null) {
      yield r'source';
      yield serializers.serialize(
        object.source_,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.configured != null) {
      yield r'configured';
      yield serializers.serialize(
        object.configured,
        specifiedType: const FullType(bool),
      );
    }
    if (object.enabled != null) {
      yield r'enabled';
      yield serializers.serialize(
        object.enabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.remote != null) {
      yield r'remote';
      yield serializers.serialize(
        object.remote,
        specifiedType: const FullType(bool),
      );
    }
    if (object.host != null) {
      yield r'host';
      yield serializers.serialize(
        object.host,
        specifiedType: const FullType(String),
      );
    }
    if (object.hasKey != null) {
      yield r'hasKey';
      yield serializers.serialize(
        object.hasKey,
        specifiedType: const FullType(bool),
      );
    }
    if (object.hasToken != null) {
      yield r'hasToken';
      yield serializers.serialize(
        object.hasToken,
        specifiedType: const FullType(bool),
      );
    }
    if (object.trusted != null) {
      yield r'trusted';
      yield serializers.serialize(
        object.trusted,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextProviderListProvidersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextProviderListProvidersInnerBuilder result,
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
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ContextProviderListProvidersInnerKindEnum),
          ) as ContextProviderListProvidersInnerKindEnum?;
          if (valueDes == null) continue;
          result.kind = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.source_ = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'configured':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.configured = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.enabled = valueDes;
          break;
        case r'remote':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.remote = valueDes;
          break;
        case r'host':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.host = valueDes;
          break;
        case r'hasKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.hasKey = valueDes;
          break;
        case r'hasToken':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.hasToken = valueDes;
          break;
        case r'trusted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.trusted = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextProviderListProvidersInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextProviderListProvidersInnerBuilder();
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


class ContextProviderListProvidersInnerKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'bedrock')
  static const ContextProviderListProvidersInnerKindEnum bedrock = _$contextProviderListProvidersInnerKindEnum_bedrock;
  @BuiltValueEnumConst(wireName: r'gateway')
  static const ContextProviderListProvidersInnerKindEnum gateway = _$contextProviderListProvidersInnerKindEnum_gateway;
  @BuiltValueEnumConst(wireName: r'bucket')
  static const ContextProviderListProvidersInnerKindEnum bucket = _$contextProviderListProvidersInnerKindEnum_bucket;

  static Serializer<ContextProviderListProvidersInnerKindEnum> get serializer => _$contextProviderListProvidersInnerKindEnumSerializer;

  const ContextProviderListProvidersInnerKindEnum._(String name): super(name);

  static BuiltSet<ContextProviderListProvidersInnerKindEnum> get values => _$contextProviderListProvidersInnerKindEnumValues;
  static ContextProviderListProvidersInnerKindEnum valueOf(String name) => _$contextProviderListProvidersInnerKindEnumValueOf(name);
}

