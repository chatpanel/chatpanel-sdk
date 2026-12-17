//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/video_transcript.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'video_transcript_response.g.dart';

/// VideoTranscriptResponse
///
/// Properties:
/// * [transcript] 
@BuiltValue()
abstract class VideoTranscriptResponse implements Built<VideoTranscriptResponse, VideoTranscriptResponseBuilder> {
  @BuiltValueField(wireName: r'transcript')
  VideoTranscript get transcript;

  VideoTranscriptResponse._();

  factory VideoTranscriptResponse([void updates(VideoTranscriptResponseBuilder b)]) = _$VideoTranscriptResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VideoTranscriptResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<VideoTranscriptResponse> get serializer => _$VideoTranscriptResponseSerializer();
}

class _$VideoTranscriptResponseSerializer implements PrimitiveSerializer<VideoTranscriptResponse> {
  @override
  final Iterable<Type> types = const [VideoTranscriptResponse, _$VideoTranscriptResponse];

  @override
  final String wireName = r'VideoTranscriptResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VideoTranscriptResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'transcript';
    yield serializers.serialize(
      object.transcript,
      specifiedType: const FullType(VideoTranscript),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    VideoTranscriptResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VideoTranscriptResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'transcript':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(VideoTranscript),
          ) as VideoTranscript;
          result.transcript.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VideoTranscriptResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VideoTranscriptResponseBuilder();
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


