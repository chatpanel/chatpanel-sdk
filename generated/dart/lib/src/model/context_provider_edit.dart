//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_provider_edit.g.dart';

/// One configured provider. bedrock: region, knowledgeBaseId, accessKeyId, secretAccessKey, sessionToken? · gateway: url (https), token, trusted? · bucket: provider (oci|r2|aws|minio|b2|custom), endpoint?, namespace? (OCI), accountId? (R2), region, bucket, prefix, addressing (path|virtual), role (replica|builder), kbId, pollMinutes, credentials { accessKeyId, secretAccessKey } or { profile, from: aws|oci } (a profile on the gateway's computer — GET /v1/context/profiles; an OCI config profile signs OCI's own API and finds the namespace itself). A Bedrock source may also name credentials { profile }.
///
/// Properties:
/// * [id] 
/// * [kind] 
/// * [name] 
/// * [enabled] 
/// * [remove] 
@BuiltValue()
abstract class ContextProviderEdit implements Built<ContextProviderEdit, ContextProviderEditBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'kind')
  ContextProviderEditKindEnum? get kind;
  // enum kindEnum {  bedrock,  gateway,  bucket,  };

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'enabled')
  bool? get enabled;

  @BuiltValueField(wireName: r'remove')
  bool? get remove;

  ContextProviderEdit._();

  factory ContextProviderEdit([void updates(ContextProviderEditBuilder b)]) = _$ContextProviderEdit;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextProviderEditBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextProviderEdit> get serializer => _$ContextProviderEditSerializer();
}

class _$ContextProviderEditSerializer implements PrimitiveSerializer<ContextProviderEdit> {
  @override
  final Iterable<Type> types = const [ContextProviderEdit, _$ContextProviderEdit];

  @override
  final String wireName = r'ContextProviderEdit';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextProviderEdit object, {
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
        specifiedType: const FullType(ContextProviderEditKindEnum),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.enabled != null) {
      yield r'enabled';
      yield serializers.serialize(
        object.enabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.remove != null) {
      yield r'remove';
      yield serializers.serialize(
        object.remove,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextProviderEdit object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextProviderEditBuilder result,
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
            specifiedType: const FullType.nullable(ContextProviderEditKindEnum),
          ) as ContextProviderEditKindEnum?;
          if (valueDes == null) continue;
          result.kind = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.enabled = valueDes;
          break;
        case r'remove':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.remove = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextProviderEdit deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextProviderEditBuilder();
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


class ContextProviderEditKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'bedrock')
  static const ContextProviderEditKindEnum bedrock = _$contextProviderEditKindEnum_bedrock;
  @BuiltValueEnumConst(wireName: r'gateway')
  static const ContextProviderEditKindEnum gateway = _$contextProviderEditKindEnum_gateway;
  @BuiltValueEnumConst(wireName: r'bucket')
  static const ContextProviderEditKindEnum bucket = _$contextProviderEditKindEnum_bucket;

  static Serializer<ContextProviderEditKindEnum> get serializer => _$contextProviderEditKindEnumSerializer;

  const ContextProviderEditKindEnum._(String name): super(name);

  static BuiltSet<ContextProviderEditKindEnum> get values => _$contextProviderEditKindEnumValues;
  static ContextProviderEditKindEnum valueOf(String name) => _$contextProviderEditKindEnumValueOf(name);
}

