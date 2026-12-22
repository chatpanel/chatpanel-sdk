//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kept_audio_sessions_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kept_audio.g.dart';

/// KeptAudio
///
/// Properties:
/// * [count] - Sessions kept.
/// * [bytes] - Their size on disk.
/// * [folder] - Where they are, on this computer.
/// * [open] - Kept sessions still being recorded.
/// * [forgets] - This gateway can delete one meeting's audio (0.238.0+).
/// * [sessions] - Newest first (at most 200).
@BuiltValue()
abstract class KeptAudio implements Built<KeptAudio, KeptAudioBuilder> {
  /// Sessions kept.
  @BuiltValueField(wireName: r'count')
  int get count;

  /// Their size on disk.
  @BuiltValueField(wireName: r'bytes')
  int get bytes;

  /// Where they are, on this computer.
  @BuiltValueField(wireName: r'folder')
  String get folder;

  /// Kept sessions still being recorded.
  @BuiltValueField(wireName: r'open')
  int get open;

  /// This gateway can delete one meeting's audio (0.238.0+).
  @BuiltValueField(wireName: r'forgets')
  bool? get forgets;

  /// Newest first (at most 200).
  @BuiltValueField(wireName: r'sessions')
  BuiltList<KeptAudioSessionsInner> get sessions;

  KeptAudio._();

  factory KeptAudio([void updates(KeptAudioBuilder b)]) = _$KeptAudio;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KeptAudioBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KeptAudio> get serializer => _$KeptAudioSerializer();
}

class _$KeptAudioSerializer implements PrimitiveSerializer<KeptAudio> {
  @override
  final Iterable<Type> types = const [KeptAudio, _$KeptAudio];

  @override
  final String wireName = r'KeptAudio';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KeptAudio object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(int),
    );
    yield r'bytes';
    yield serializers.serialize(
      object.bytes,
      specifiedType: const FullType(int),
    );
    yield r'folder';
    yield serializers.serialize(
      object.folder,
      specifiedType: const FullType(String),
    );
    yield r'open';
    yield serializers.serialize(
      object.open,
      specifiedType: const FullType(int),
    );
    if (object.forgets != null) {
      yield r'forgets';
      yield serializers.serialize(
        object.forgets,
        specifiedType: const FullType(bool),
      );
    }
    yield r'sessions';
    yield serializers.serialize(
      object.sessions,
      specifiedType: const FullType(BuiltList, [FullType(KeptAudioSessionsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KeptAudio object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KeptAudioBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.count = valueDes;
          break;
        case r'bytes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.bytes = valueDes;
          break;
        case r'folder':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.folder = valueDes;
          break;
        case r'open':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.open = valueDes;
          break;
        case r'forgets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.forgets = valueDes;
          break;
        case r'sessions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KeptAudioSessionsInner)]),
          ) as BuiltList<KeptAudioSessionsInner>;
          result.sessions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KeptAudio deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KeptAudioBuilder();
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


