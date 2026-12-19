//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/routine.dart';
import 'package:chatpanel/src/model/task_summary.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'routines_run200_response.g.dart';

/// RoutinesRun200Response
///
/// Properties:
/// * [ok] 
/// * [routine] 
/// * [task] 
@BuiltValue()
abstract class RoutinesRun200Response implements Built<RoutinesRun200Response, RoutinesRun200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'routine')
  Routine get routine;

  @BuiltValueField(wireName: r'task')
  TaskSummary get task;

  RoutinesRun200Response._();

  factory RoutinesRun200Response([void updates(RoutinesRun200ResponseBuilder b)]) = _$RoutinesRun200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RoutinesRun200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RoutinesRun200Response> get serializer => _$RoutinesRun200ResponseSerializer();
}

class _$RoutinesRun200ResponseSerializer implements PrimitiveSerializer<RoutinesRun200Response> {
  @override
  final Iterable<Type> types = const [RoutinesRun200Response, _$RoutinesRun200Response];

  @override
  final String wireName = r'RoutinesRun200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RoutinesRun200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'routine';
    yield serializers.serialize(
      object.routine,
      specifiedType: const FullType(Routine),
    );
    yield r'task';
    yield serializers.serialize(
      object.task,
      specifiedType: const FullType(TaskSummary),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RoutinesRun200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RoutinesRun200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        case r'routine':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Routine),
          ) as Routine;
          result.routine.replace(valueDes);
          break;
        case r'task':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskSummary),
          ) as TaskSummary;
          result.task.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RoutinesRun200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RoutinesRun200ResponseBuilder();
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


