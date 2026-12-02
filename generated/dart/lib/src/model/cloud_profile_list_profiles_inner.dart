//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cloud_profile_list_profiles_inner.g.dart';

/// CloudProfileListProfilesInner
///
/// Properties:
/// * [from] - aws: the shared credentials file (any S3-compatible store, Bedrock) · oci: an OCI config profile (OCI Object Storage, its own API).
/// * [name] 
/// * [region] 
/// * [endpoint] - The profile's endpoint_url
/// * [usable] 
/// * [why] - Why a profile cannot sign here.
@BuiltValue()
abstract class CloudProfileListProfilesInner implements Built<CloudProfileListProfilesInner, CloudProfileListProfilesInnerBuilder> {
  /// aws: the shared credentials file (any S3-compatible store, Bedrock) · oci: an OCI config profile (OCI Object Storage, its own API).
  @BuiltValueField(wireName: r'from')
  CloudProfileListProfilesInnerFromEnum get from;
  // enum fromEnum {  aws,  oci,  };

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'region')
  String? get region;

  /// The profile's endpoint_url
  @BuiltValueField(wireName: r'endpoint')
  String? get endpoint;

  @BuiltValueField(wireName: r'usable')
  bool get usable;

  /// Why a profile cannot sign here.
  @BuiltValueField(wireName: r'why')
  String? get why;

  CloudProfileListProfilesInner._();

  factory CloudProfileListProfilesInner([void updates(CloudProfileListProfilesInnerBuilder b)]) = _$CloudProfileListProfilesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CloudProfileListProfilesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CloudProfileListProfilesInner> get serializer => _$CloudProfileListProfilesInnerSerializer();
}

class _$CloudProfileListProfilesInnerSerializer implements PrimitiveSerializer<CloudProfileListProfilesInner> {
  @override
  final Iterable<Type> types = const [CloudProfileListProfilesInner, _$CloudProfileListProfilesInner];

  @override
  final String wireName = r'CloudProfileListProfilesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CloudProfileListProfilesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'from';
    yield serializers.serialize(
      object.from,
      specifiedType: const FullType(CloudProfileListProfilesInnerFromEnum),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.region != null) {
      yield r'region';
      yield serializers.serialize(
        object.region,
        specifiedType: const FullType(String),
      );
    }
    if (object.endpoint != null) {
      yield r'endpoint';
      yield serializers.serialize(
        object.endpoint,
        specifiedType: const FullType(String),
      );
    }
    yield r'usable';
    yield serializers.serialize(
      object.usable,
      specifiedType: const FullType(bool),
    );
    if (object.why != null) {
      yield r'why';
      yield serializers.serialize(
        object.why,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CloudProfileListProfilesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CloudProfileListProfilesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CloudProfileListProfilesInnerFromEnum),
          ) as CloudProfileListProfilesInnerFromEnum;
          result.from = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'region':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.region = valueDes;
          break;
        case r'endpoint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.endpoint = valueDes;
          break;
        case r'usable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.usable = valueDes;
          break;
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.why = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CloudProfileListProfilesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CloudProfileListProfilesInnerBuilder();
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


/// aws: the shared credentials file (any S3-compatible store, Bedrock) · oci: an OCI config profile (OCI Object Storage, its own API).
class CloudProfileListProfilesInnerFromEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'aws')
  static const CloudProfileListProfilesInnerFromEnum aws = _$cloudProfileListProfilesInnerFromEnum_aws;
  @BuiltValueEnumConst(wireName: r'oci')
  static const CloudProfileListProfilesInnerFromEnum oci = _$cloudProfileListProfilesInnerFromEnum_oci;

  static Serializer<CloudProfileListProfilesInnerFromEnum> get serializer => _$cloudProfileListProfilesInnerFromEnumSerializer;

  const CloudProfileListProfilesInnerFromEnum._(String name): super(name);

  static BuiltSet<CloudProfileListProfilesInnerFromEnum> get values => _$cloudProfileListProfilesInnerFromEnumValues;
  static CloudProfileListProfilesInnerFromEnum valueOf(String name) => _$cloudProfileListProfilesInnerFromEnumValueOf(name);
}

