//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_show_request.g.dart';

/// TasksShowRequest
///
/// Properties:
/// * [id] 
@BuiltValue()
abstract class TasksShowRequest implements Built<TasksShowRequest, TasksShowRequestBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  TasksShowRequest._();

  factory TasksShowRequest([void updates(TasksShowRequestBuilder b)]) = _$TasksShowRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksShowRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksShowRequest> get serializer => _$TasksShowRequestSerializer();
}

class _$TasksShowRequestSerializer implements PrimitiveSerializer<TasksShowRequest> {
  @override
  final Iterable<Type> types = const [TasksShowRequest, _$TasksShowRequest];

  @override
  final String wireName = r'TasksShowRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksShowRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksShowRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksShowRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksShowRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksShowRequestBuilder();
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


