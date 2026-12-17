//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'video_progress.g.dart';

/// VideoProgress
///
/// Properties:
/// * [stage] 
/// * [seconds] - Seconds of the recording heard so far.
/// * [of_] - Its length in seconds, once known.
/// * [left] - About how many seconds of work are left.
@BuiltValue()
abstract class VideoProgress implements Built<VideoProgress, VideoProgressBuilder> {
  @BuiltValueField(wireName: r'stage')
  VideoProgressStageEnum? get stage;
  // enum stageEnum {  waiting,  fetching,  loading,  transcribing,  };

  /// Seconds of the recording heard so far.
  @BuiltValueField(wireName: r'seconds')
  num? get seconds;

  /// Its length in seconds, once known.
  @BuiltValueField(wireName: r'of')
  num? get of_;

  /// About how many seconds of work are left.
  @BuiltValueField(wireName: r'left')
  num? get left;

  VideoProgress._();

  factory VideoProgress([void updates(VideoProgressBuilder b)]) = _$VideoProgress;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VideoProgressBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<VideoProgress> get serializer => _$VideoProgressSerializer();
}

class _$VideoProgressSerializer implements PrimitiveSerializer<VideoProgress> {
  @override
  final Iterable<Type> types = const [VideoProgress, _$VideoProgress];

  @override
  final String wireName = r'VideoProgress';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VideoProgress object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.stage != null) {
      yield r'stage';
      yield serializers.serialize(
        object.stage,
        specifiedType: const FullType(VideoProgressStageEnum),
      );
    }
    if (object.seconds != null) {
      yield r'seconds';
      yield serializers.serialize(
        object.seconds,
        specifiedType: const FullType(num),
      );
    }
    if (object.of_ != null) {
      yield r'of';
      yield serializers.serialize(
        object.of_,
        specifiedType: const FullType(num),
      );
    }
    if (object.left != null) {
      yield r'left';
      yield serializers.serialize(
        object.left,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    VideoProgress object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VideoProgressBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'stage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(VideoProgressStageEnum),
          ) as VideoProgressStageEnum?;
          if (valueDes == null) continue;
          result.stage = valueDes;
          break;
        case r'seconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.seconds = valueDes;
          break;
        case r'of':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.of_ = valueDes;
          break;
        case r'left':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.left = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VideoProgress deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VideoProgressBuilder();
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


class VideoProgressStageEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'waiting')
  static const VideoProgressStageEnum waiting = _$videoProgressStageEnum_waiting;
  @BuiltValueEnumConst(wireName: r'fetching')
  static const VideoProgressStageEnum fetching = _$videoProgressStageEnum_fetching;
  @BuiltValueEnumConst(wireName: r'loading')
  static const VideoProgressStageEnum loading = _$videoProgressStageEnum_loading;
  @BuiltValueEnumConst(wireName: r'transcribing')
  static const VideoProgressStageEnum transcribing = _$videoProgressStageEnum_transcribing;

  static Serializer<VideoProgressStageEnum> get serializer => _$videoProgressStageEnumSerializer;

  const VideoProgressStageEnum._(String name): super(name);

  static BuiltSet<VideoProgressStageEnum> get values => _$videoProgressStageEnumValues;
  static VideoProgressStageEnum valueOf(String name) => _$videoProgressStageEnumValueOf(name);
}

