//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kept_audio_sessions_inner.g.dart';

/// KeptAudioSessionsInner
///
/// Properties:
/// * [id] 
/// * [dir] 
/// * [startedAt] 
/// * [endedAt] 
/// * [seconds] 
@BuiltValue()
abstract class KeptAudioSessionsInner implements Built<KeptAudioSessionsInner, KeptAudioSessionsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'dir')
  String get dir;

  @BuiltValueField(wireName: r'startedAt')
  num? get startedAt;

  @BuiltValueField(wireName: r'endedAt')
  num? get endedAt;

  @BuiltValueField(wireName: r'seconds')
  num? get seconds;

  KeptAudioSessionsInner._();

  factory KeptAudioSessionsInner([void updates(KeptAudioSessionsInnerBuilder b)]) = _$KeptAudioSessionsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KeptAudioSessionsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KeptAudioSessionsInner> get serializer => _$KeptAudioSessionsInnerSerializer();
}

class _$KeptAudioSessionsInnerSerializer implements PrimitiveSerializer<KeptAudioSessionsInner> {
  @override
  final Iterable<Type> types = const [KeptAudioSessionsInner, _$KeptAudioSessionsInner];

  @override
  final String wireName = r'KeptAudioSessionsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KeptAudioSessionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'dir';
    yield serializers.serialize(
      object.dir,
      specifiedType: const FullType(String),
    );
    if (object.startedAt != null) {
      yield r'startedAt';
      yield serializers.serialize(
        object.startedAt,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.endedAt != null) {
      yield r'endedAt';
      yield serializers.serialize(
        object.endedAt,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.seconds != null) {
      yield r'seconds';
      yield serializers.serialize(
        object.seconds,
        specifiedType: const FullType.nullable(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KeptAudioSessionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KeptAudioSessionsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'dir':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.dir = valueDes;
          break;
        case r'startedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.startedAt = valueDes;
          break;
        case r'endedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.endedAt = valueDes;
          break;
        case r'seconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.seconds = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KeptAudioSessionsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KeptAudioSessionsInnerBuilder();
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


