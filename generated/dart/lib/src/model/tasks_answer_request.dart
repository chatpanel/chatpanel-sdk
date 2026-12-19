//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_answer_request.g.dart';

/// TasksAnswerRequest
///
/// Properties:
/// * [needId] 
/// * [choice] 
/// * [text] 
/// * [via] - The answer came from a chat app; see above.
@BuiltValue()
abstract class TasksAnswerRequest implements Built<TasksAnswerRequest, TasksAnswerRequestBuilder> {
  @BuiltValueField(wireName: r'needId')
  String get needId;

  @BuiltValueField(wireName: r'choice')
  TasksAnswerRequestChoiceEnum get choice;
  // enum choiceEnum {  done,  skip,  allow,  deny,  reply,  stop,  };

  @BuiltValueField(wireName: r'text')
  String? get text;

  /// The answer came from a chat app; see above.
  @BuiltValueField(wireName: r'via')
  TasksAnswerRequestViaEnum? get via;
  // enum viaEnum {  channel,  };

  TasksAnswerRequest._();

  factory TasksAnswerRequest([void updates(TasksAnswerRequestBuilder b)]) = _$TasksAnswerRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksAnswerRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksAnswerRequest> get serializer => _$TasksAnswerRequestSerializer();
}

class _$TasksAnswerRequestSerializer implements PrimitiveSerializer<TasksAnswerRequest> {
  @override
  final Iterable<Type> types = const [TasksAnswerRequest, _$TasksAnswerRequest];

  @override
  final String wireName = r'TasksAnswerRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksAnswerRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'needId';
    yield serializers.serialize(
      object.needId,
      specifiedType: const FullType(String),
    );
    yield r'choice';
    yield serializers.serialize(
      object.choice,
      specifiedType: const FullType(TasksAnswerRequestChoiceEnum),
    );
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
    if (object.via != null) {
      yield r'via';
      yield serializers.serialize(
        object.via,
        specifiedType: const FullType(TasksAnswerRequestViaEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksAnswerRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksAnswerRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'needId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.needId = valueDes;
          break;
        case r'choice':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TasksAnswerRequestChoiceEnum),
          ) as TasksAnswerRequestChoiceEnum;
          result.choice = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        case r'via':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TasksAnswerRequestViaEnum),
          ) as TasksAnswerRequestViaEnum?;
          if (valueDes == null) continue;
          result.via = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksAnswerRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksAnswerRequestBuilder();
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


class TasksAnswerRequestChoiceEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'done')
  static const TasksAnswerRequestChoiceEnum done = _$tasksAnswerRequestChoiceEnum_done;
  @BuiltValueEnumConst(wireName: r'skip')
  static const TasksAnswerRequestChoiceEnum skip = _$tasksAnswerRequestChoiceEnum_skip;
  @BuiltValueEnumConst(wireName: r'allow')
  static const TasksAnswerRequestChoiceEnum allow = _$tasksAnswerRequestChoiceEnum_allow;
  @BuiltValueEnumConst(wireName: r'deny')
  static const TasksAnswerRequestChoiceEnum deny = _$tasksAnswerRequestChoiceEnum_deny;
  @BuiltValueEnumConst(wireName: r'reply')
  static const TasksAnswerRequestChoiceEnum reply = _$tasksAnswerRequestChoiceEnum_reply;
  @BuiltValueEnumConst(wireName: r'stop')
  static const TasksAnswerRequestChoiceEnum stop = _$tasksAnswerRequestChoiceEnum_stop;

  static Serializer<TasksAnswerRequestChoiceEnum> get serializer => _$tasksAnswerRequestChoiceEnumSerializer;

  const TasksAnswerRequestChoiceEnum._(String name): super(name);

  static BuiltSet<TasksAnswerRequestChoiceEnum> get values => _$tasksAnswerRequestChoiceEnumValues;
  static TasksAnswerRequestChoiceEnum valueOf(String name) => _$tasksAnswerRequestChoiceEnumValueOf(name);
}

/// The answer came from a chat app; see above.
class TasksAnswerRequestViaEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'channel')
  static const TasksAnswerRequestViaEnum channel = _$tasksAnswerRequestViaEnum_channel;

  static Serializer<TasksAnswerRequestViaEnum> get serializer => _$tasksAnswerRequestViaEnumSerializer;

  const TasksAnswerRequestViaEnum._(String name): super(name);

  static BuiltSet<TasksAnswerRequestViaEnum> get values => _$tasksAnswerRequestViaEnumValues;
  static TasksAnswerRequestViaEnum valueOf(String name) => _$tasksAnswerRequestViaEnumValueOf(name);
}

