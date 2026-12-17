//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'video_transcript_request.g.dart';

/// One of `url` or `path`.
///
/// Properties:
/// * [url] - An http(s) link: a YouTube video, a media file, or a page that plays one.
/// * [path] - The full path of a video or audio file on this machine (the owner's own client, on this machine).
/// * [media] - With `url`: addresses the person's own tab saw the page's player load, tried before the page.
/// * [title] - With `url`: what the page calls it.
/// * [waitMs] - How long the answer may be held before it is 202.
@BuiltValue()
abstract class VideoTranscriptRequest implements Built<VideoTranscriptRequest, VideoTranscriptRequestBuilder> {
  /// An http(s) link: a YouTube video, a media file, or a page that plays one.
  @BuiltValueField(wireName: r'url')
  String? get url;

  /// The full path of a video or audio file on this machine (the owner's own client, on this machine).
  @BuiltValueField(wireName: r'path')
  String? get path;

  /// With `url`: addresses the person's own tab saw the page's player load, tried before the page.
  @BuiltValueField(wireName: r'media')
  BuiltList<String>? get media;

  /// With `url`: what the page calls it.
  @BuiltValueField(wireName: r'title')
  String? get title;

  /// How long the answer may be held before it is 202.
  @BuiltValueField(wireName: r'waitMs')
  int? get waitMs;

  VideoTranscriptRequest._();

  factory VideoTranscriptRequest([void updates(VideoTranscriptRequestBuilder b)]) = _$VideoTranscriptRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VideoTranscriptRequestBuilder b) => b
      ..waitMs = 20000;

  @BuiltValueSerializer(custom: true)
  static Serializer<VideoTranscriptRequest> get serializer => _$VideoTranscriptRequestSerializer();
}

class _$VideoTranscriptRequestSerializer implements PrimitiveSerializer<VideoTranscriptRequest> {
  @override
  final Iterable<Type> types = const [VideoTranscriptRequest, _$VideoTranscriptRequest];

  @override
  final String wireName = r'VideoTranscriptRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VideoTranscriptRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.media != null) {
      yield r'media';
      yield serializers.serialize(
        object.media,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.waitMs != null) {
      yield r'waitMs';
      yield serializers.serialize(
        object.waitMs,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    VideoTranscriptRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VideoTranscriptRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'media':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.media.replace(valueDes);
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'waitMs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.waitMs = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VideoTranscriptRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VideoTranscriptRequestBuilder();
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


