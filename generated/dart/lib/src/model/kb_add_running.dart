//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/video_progress.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_add_running.g.dart';

/// KbAddRunning
///
/// Properties:
/// * [running] 
/// * [message] - How far it is, as a sentence to pass on.
/// * [progress] 
/// * [added] - Empty: nothing has been added yet.
/// * [skipped] 
@BuiltValue()
abstract class KbAddRunning implements Built<KbAddRunning, KbAddRunningBuilder> {
  @BuiltValueField(wireName: r'running')
  bool get running;

  /// How far it is, as a sentence to pass on.
  @BuiltValueField(wireName: r'message')
  String get message;

  @BuiltValueField(wireName: r'progress')
  VideoProgress? get progress;

  /// Empty: nothing has been added yet.
  @BuiltValueField(wireName: r'added')
  BuiltList<BuiltMap<String, JsonObject?>> get added;

  @BuiltValueField(wireName: r'skipped')
  BuiltList<BuiltMap<String, JsonObject?>>? get skipped;

  KbAddRunning._();

  factory KbAddRunning([void updates(KbAddRunningBuilder b)]) = _$KbAddRunning;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbAddRunningBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbAddRunning> get serializer => _$KbAddRunningSerializer();
}

class _$KbAddRunningSerializer implements PrimitiveSerializer<KbAddRunning> {
  @override
  final Iterable<Type> types = const [KbAddRunning, _$KbAddRunning];

  @override
  final String wireName = r'KbAddRunning';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbAddRunning object, {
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
    yield r'added';
    yield serializers.serialize(
      object.added,
      specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
    );
    if (object.skipped != null) {
      yield r'skipped';
      yield serializers.serialize(
        object.skipped,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbAddRunning object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbAddRunningBuilder result,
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
        case r'added':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>;
          result.added.replace(valueDes);
          break;
        case r'skipped':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.skipped.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbAddRunning deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbAddRunningBuilder();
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


