//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'video_transcript.g.dart';

/// VideoTranscript
///
/// Properties:
/// * [title] 
/// * [url] 
/// * [path] 
/// * [language] 
/// * [source_] - `captions`, or `speech`: a speech model's words, where a name may be misspelt.
/// * [heard] - Transcribed from its sound.
/// * [durationSec] 
/// * [text] - Markdown: what it is, then `## Transcript` with a `[m:ss]` moment on each paragraph.
/// * [chars] 
@BuiltValue()
abstract class VideoTranscript implements Built<VideoTranscript, VideoTranscriptBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'url')
  String? get url;

  @BuiltValueField(wireName: r'path')
  String? get path;

  @BuiltValueField(wireName: r'language')
  String? get language;

  /// `captions`, or `speech`: a speech model's words, where a name may be misspelt.
  @BuiltValueField(wireName: r'source')
  String? get source_;

  /// Transcribed from its sound.
  @BuiltValueField(wireName: r'heard')
  bool? get heard;

  @BuiltValueField(wireName: r'durationSec')
  int? get durationSec;

  /// Markdown: what it is, then `## Transcript` with a `[m:ss]` moment on each paragraph.
  @BuiltValueField(wireName: r'text')
  String get text;

  @BuiltValueField(wireName: r'chars')
  int? get chars;

  VideoTranscript._();

  factory VideoTranscript([void updates(VideoTranscriptBuilder b)]) = _$VideoTranscript;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VideoTranscriptBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<VideoTranscript> get serializer => _$VideoTranscriptSerializer();
}

class _$VideoTranscriptSerializer implements PrimitiveSerializer<VideoTranscript> {
  @override
  final Iterable<Type> types = const [VideoTranscript, _$VideoTranscript];

  @override
  final String wireName = r'VideoTranscript';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VideoTranscript object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.url != null) {
      yield r'url';
      yield serializers.serialize(
        object.url,
        specifiedType: const FullType(String),
      );
    }
    if (object.path != null) {
      yield r'path';
      yield serializers.serialize(
        object.path,
        specifiedType: const FullType(String),
      );
    }
    if (object.language != null) {
      yield r'language';
      yield serializers.serialize(
        object.language,
        specifiedType: const FullType(String),
      );
    }
    if (object.source_ != null) {
      yield r'source';
      yield serializers.serialize(
        object.source_,
        specifiedType: const FullType(String),
      );
    }
    if (object.heard != null) {
      yield r'heard';
      yield serializers.serialize(
        object.heard,
        specifiedType: const FullType(bool),
      );
    }
    if (object.durationSec != null) {
      yield r'durationSec';
      yield serializers.serialize(
        object.durationSec,
        specifiedType: const FullType(int),
      );
    }
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    if (object.chars != null) {
      yield r'chars';
      yield serializers.serialize(
        object.chars,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    VideoTranscript object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VideoTranscriptBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.url = valueDes;
          break;
        case r'path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.path = valueDes;
          break;
        case r'language':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.language = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.source_ = valueDes;
          break;
        case r'heard':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.heard = valueDes;
          break;
        case r'durationSec':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.durationSec = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'chars':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.chars = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VideoTranscript deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VideoTranscriptBuilder();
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


