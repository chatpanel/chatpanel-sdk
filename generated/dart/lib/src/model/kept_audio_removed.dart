//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kept_audio_removed.g.dart';

/// KeptAudioRemoved
///
/// Properties:
/// * [ok] 
/// * [removed] - Sessions deleted.
/// * [failed] - Sessions that could not be deleted; tried again at the next deletion or sweep.
/// * [recording] - Sessions still recording; deleted when they end.
@BuiltValue()
abstract class KeptAudioRemoved implements Built<KeptAudioRemoved, KeptAudioRemovedBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool? get ok;

  /// Sessions deleted.
  @BuiltValueField(wireName: r'removed')
  int get removed;

  /// Sessions that could not be deleted; tried again at the next deletion or sweep.
  @BuiltValueField(wireName: r'failed')
  int get failed;

  /// Sessions still recording; deleted when they end.
  @BuiltValueField(wireName: r'recording')
  int get recording;

  KeptAudioRemoved._();

  factory KeptAudioRemoved([void updates(KeptAudioRemovedBuilder b)]) = _$KeptAudioRemoved;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KeptAudioRemovedBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KeptAudioRemoved> get serializer => _$KeptAudioRemovedSerializer();
}

class _$KeptAudioRemovedSerializer implements PrimitiveSerializer<KeptAudioRemoved> {
  @override
  final Iterable<Type> types = const [KeptAudioRemoved, _$KeptAudioRemoved];

  @override
  final String wireName = r'KeptAudioRemoved';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KeptAudioRemoved object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.ok != null) {
      yield r'ok';
      yield serializers.serialize(
        object.ok,
        specifiedType: const FullType(bool),
      );
    }
    yield r'removed';
    yield serializers.serialize(
      object.removed,
      specifiedType: const FullType(int),
    );
    yield r'failed';
    yield serializers.serialize(
      object.failed,
      specifiedType: const FullType(int),
    );
    yield r'recording';
    yield serializers.serialize(
      object.recording,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KeptAudioRemoved object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KeptAudioRemovedBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.ok = valueDes;
          break;
        case r'removed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.removed = valueDes;
          break;
        case r'failed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.failed = valueDes;
          break;
        case r'recording':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.recording = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KeptAudioRemoved deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KeptAudioRemovedBuilder();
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


