//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_choice.g.dart';

/// TaskChoice
///
/// Properties:
/// * [choice] 
/// * [label] - The card's words: I'm done, Skip, Allow, Deny, Reply, Stop task.
@BuiltValue()
abstract class TaskChoice implements Built<TaskChoice, TaskChoiceBuilder> {
  @BuiltValueField(wireName: r'choice')
  TaskChoiceChoiceEnum get choice;
  // enum choiceEnum {  done,  skip,  allow,  deny,  reply,  stop,  };

  /// The card's words: I'm done, Skip, Allow, Deny, Reply, Stop task.
  @BuiltValueField(wireName: r'label')
  String get label;

  TaskChoice._();

  factory TaskChoice([void updates(TaskChoiceBuilder b)]) = _$TaskChoice;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskChoiceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskChoice> get serializer => _$TaskChoiceSerializer();
}

class _$TaskChoiceSerializer implements PrimitiveSerializer<TaskChoice> {
  @override
  final Iterable<Type> types = const [TaskChoice, _$TaskChoice];

  @override
  final String wireName = r'TaskChoice';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskChoice object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'choice';
    yield serializers.serialize(
      object.choice,
      specifiedType: const FullType(TaskChoiceChoiceEnum),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TaskChoice object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskChoiceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'choice':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskChoiceChoiceEnum),
          ) as TaskChoiceChoiceEnum;
          result.choice = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TaskChoice deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskChoiceBuilder();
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


class TaskChoiceChoiceEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'done')
  static const TaskChoiceChoiceEnum done = _$taskChoiceChoiceEnum_done;
  @BuiltValueEnumConst(wireName: r'skip')
  static const TaskChoiceChoiceEnum skip = _$taskChoiceChoiceEnum_skip;
  @BuiltValueEnumConst(wireName: r'allow')
  static const TaskChoiceChoiceEnum allow = _$taskChoiceChoiceEnum_allow;
  @BuiltValueEnumConst(wireName: r'deny')
  static const TaskChoiceChoiceEnum deny = _$taskChoiceChoiceEnum_deny;
  @BuiltValueEnumConst(wireName: r'reply')
  static const TaskChoiceChoiceEnum reply = _$taskChoiceChoiceEnum_reply;
  @BuiltValueEnumConst(wireName: r'stop')
  static const TaskChoiceChoiceEnum stop = _$taskChoiceChoiceEnum_stop;

  static Serializer<TaskChoiceChoiceEnum> get serializer => _$taskChoiceChoiceEnumSerializer;

  const TaskChoiceChoiceEnum._(String name): super(name);

  static BuiltSet<TaskChoiceChoiceEnum> get values => _$taskChoiceChoiceEnumValues;
  static TaskChoiceChoiceEnum valueOf(String name) => _$taskChoiceChoiceEnumValueOf(name);
}

