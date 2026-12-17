//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/video_progress.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'video_transcript_running.g.dart';

/// VideoTranscriptRunning
///
/// Properties:
/// * [running] 
/// * [message] - How far it is, as a sentence to pass on.
/// * [progress] 
@BuiltValue()
abstract class VideoTranscriptRunning implements Built<VideoTranscriptRunning, VideoTranscriptRunningBuilder> {
  @BuiltValueField(wireName: r'running')
  bool get running;

  /// How far it is, as a sentence to pass on.
  @BuiltValueField(wireName: r'message')
  String get message;

  @BuiltValueField(wireName: r'progress')
  VideoProgress? get progress;

  VideoTranscriptRunning._();

  factory VideoTranscriptRunning([void updates(VideoTranscriptRunningBuilder b)]) = _$VideoTranscriptRunning;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VideoTranscriptRunningBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<VideoTranscriptRunning> get serializer => _$VideoTranscriptRunningSerializer();
}

class _$VideoTranscriptRunningSerializer implements PrimitiveSerializer<VideoTranscriptRunning> {
  @override
  final Iterable<Type> types = const [VideoTranscriptRunning, _$VideoTranscriptRunning];

  @override
  final String wireName = r'VideoTranscriptRunning';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VideoTranscriptRunning object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'running';
    yield serializers.serialize(
      object.running,
      specifiedType: const FullType(bool),
    );
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
    if (object.progress != null) {
      yield r'progress';
      yield serializers.serialize(
        object.progress,
        specifiedType: const FullType(VideoProgress),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    VideoTranscriptRunning object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VideoTranscriptRunningBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'running':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.running = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        case r'progress':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(VideoProgress),
          ) as VideoProgress?;
          if (valueDes == null) continue;
          result.progress.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VideoTranscriptRunning deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VideoTranscriptRunningBuilder();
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


