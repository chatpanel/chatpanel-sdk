//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_steer_request.g.dart';

/// TasksSteerRequest
///
/// Properties:
/// * [text] 
@BuiltValue()
abstract class TasksSteerRequest implements Built<TasksSteerRequest, TasksSteerRequestBuilder> {
  @BuiltValueField(wireName: r'text')
  String get text;

  TasksSteerRequest._();

  factory TasksSteerRequest([void updates(TasksSteerRequestBuilder b)]) = _$TasksSteerRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksSteerRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksSteerRequest> get serializer => _$TasksSteerRequestSerializer();
}

class _$TasksSteerRequestSerializer implements PrimitiveSerializer<TasksSteerRequest> {
  @override
  final Iterable<Type> types = const [TasksSteerRequest, _$TasksSteerRequest];

  @override
  final String wireName = r'TasksSteerRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksSteerRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksSteerRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksSteerRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksSteerRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksSteerRequestBuilder();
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


