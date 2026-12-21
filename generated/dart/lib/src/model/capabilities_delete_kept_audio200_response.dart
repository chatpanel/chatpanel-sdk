//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'capabilities_delete_kept_audio200_response.g.dart';

/// CapabilitiesDeleteKeptAudio200Response
///
/// Properties:
/// * [ok] 
/// * [deleted] 
/// * [skipped] 
@BuiltValue()
abstract class CapabilitiesDeleteKeptAudio200Response implements Built<CapabilitiesDeleteKeptAudio200Response, CapabilitiesDeleteKeptAudio200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'deleted')
  int get deleted;

  @BuiltValueField(wireName: r'skipped')
  int get skipped;

  CapabilitiesDeleteKeptAudio200Response._();

  factory CapabilitiesDeleteKeptAudio200Response([void updates(CapabilitiesDeleteKeptAudio200ResponseBuilder b)]) = _$CapabilitiesDeleteKeptAudio200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CapabilitiesDeleteKeptAudio200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CapabilitiesDeleteKeptAudio200Response> get serializer => _$CapabilitiesDeleteKeptAudio200ResponseSerializer();
}

class _$CapabilitiesDeleteKeptAudio200ResponseSerializer implements PrimitiveSerializer<CapabilitiesDeleteKeptAudio200Response> {
  @override
  final Iterable<Type> types = const [CapabilitiesDeleteKeptAudio200Response, _$CapabilitiesDeleteKeptAudio200Response];

  @override
  final String wireName = r'CapabilitiesDeleteKeptAudio200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CapabilitiesDeleteKeptAudio200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'deleted';
    yield serializers.serialize(
      object.deleted,
      specifiedType: const FullType(int),
    );
    yield r'skipped';
    yield serializers.serialize(
      object.skipped,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CapabilitiesDeleteKeptAudio200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CapabilitiesDeleteKeptAudio200ResponseBuilder result,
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
        case r'deleted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.deleted = valueDes;
          break;
        case r'skipped':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.skipped = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CapabilitiesDeleteKeptAudio200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CapabilitiesDeleteKeptAudio200ResponseBuilder();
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


