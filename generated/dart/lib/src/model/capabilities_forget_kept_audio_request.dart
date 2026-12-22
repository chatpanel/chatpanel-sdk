//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'capabilities_forget_kept_audio_request.g.dart';

/// CapabilitiesForgetKeptAudioRequest
///
/// Properties:
/// * [records] - Meeting record ids, `meeting:<id>`.
@BuiltValue()
abstract class CapabilitiesForgetKeptAudioRequest implements Built<CapabilitiesForgetKeptAudioRequest, CapabilitiesForgetKeptAudioRequestBuilder> {
  /// Meeting record ids, `meeting:<id>`.
  @BuiltValueField(wireName: r'records')
  BuiltList<String> get records;

  CapabilitiesForgetKeptAudioRequest._();

  factory CapabilitiesForgetKeptAudioRequest([void updates(CapabilitiesForgetKeptAudioRequestBuilder b)]) = _$CapabilitiesForgetKeptAudioRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CapabilitiesForgetKeptAudioRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CapabilitiesForgetKeptAudioRequest> get serializer => _$CapabilitiesForgetKeptAudioRequestSerializer();
}

class _$CapabilitiesForgetKeptAudioRequestSerializer implements PrimitiveSerializer<CapabilitiesForgetKeptAudioRequest> {
  @override
  final Iterable<Type> types = const [CapabilitiesForgetKeptAudioRequest, _$CapabilitiesForgetKeptAudioRequest];

  @override
  final String wireName = r'CapabilitiesForgetKeptAudioRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CapabilitiesForgetKeptAudioRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'records';
    yield serializers.serialize(
      object.records,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CapabilitiesForgetKeptAudioRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CapabilitiesForgetKeptAudioRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'records':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.records.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CapabilitiesForgetKeptAudioRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CapabilitiesForgetKeptAudioRequestBuilder();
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


