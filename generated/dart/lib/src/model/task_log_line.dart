//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_log_line.g.dart';

/// TaskLogLine
///
/// Properties:
/// * [n] 
/// * [at] 
/// * [kind] 
/// * [text] 
@BuiltValue()
abstract class TaskLogLine implements Built<TaskLogLine, TaskLogLineBuilder> {
  @BuiltValueField(wireName: r'n')
  int get n;

  @BuiltValueField(wireName: r'at')
  int get at;

  @BuiltValueField(wireName: r'kind')
  TaskLogLineKindEnum get kind;
  // enum kindEnum {  step,  note,  steer,  ask,  answer,  error,  result,  };

  @BuiltValueField(wireName: r'text')
  String get text;

  TaskLogLine._();

  factory TaskLogLine([void updates(TaskLogLineBuilder b)]) = _$TaskLogLine;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskLogLineBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskLogLine> get serializer => _$TaskLogLineSerializer();
}

class _$TaskLogLineSerializer implements PrimitiveSerializer<TaskLogLine> {
  @override
  final Iterable<Type> types = const [TaskLogLine, _$TaskLogLine];

  @override
  final String wireName = r'TaskLogLine';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskLogLine object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'n';
    yield serializers.serialize(
      object.n,
      specifiedType: const FullType(int),
    );
    yield r'at';
    yield serializers.serialize(
      object.at,
      specifiedType: const FullType(int),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(TaskLogLineKindEnum),
    );
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TaskLogLine object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskLogLineBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.n = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.at = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskLogLineKindEnum),
          ) as TaskLogLineKindEnum;
          result.kind = valueDes;
          break;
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
  TaskLogLine deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskLogLineBuilder();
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


class TaskLogLineKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'step')
  static const TaskLogLineKindEnum step = _$taskLogLineKindEnum_step;
  @BuiltValueEnumConst(wireName: r'note')
  static const TaskLogLineKindEnum note = _$taskLogLineKindEnum_note;
  @BuiltValueEnumConst(wireName: r'steer')
  static const TaskLogLineKindEnum steer = _$taskLogLineKindEnum_steer;
  @BuiltValueEnumConst(wireName: r'ask')
  static const TaskLogLineKindEnum ask = _$taskLogLineKindEnum_ask;
  @BuiltValueEnumConst(wireName: r'answer')
  static const TaskLogLineKindEnum answer = _$taskLogLineKindEnum_answer;
  @BuiltValueEnumConst(wireName: r'error')
  static const TaskLogLineKindEnum error = _$taskLogLineKindEnum_error;
  @BuiltValueEnumConst(wireName: r'result')
  static const TaskLogLineKindEnum result = _$taskLogLineKindEnum_result;

  static Serializer<TaskLogLineKindEnum> get serializer => _$taskLogLineKindEnumSerializer;

  const TaskLogLineKindEnum._(String name): super(name);

  static BuiltSet<TaskLogLineKindEnum> get values => _$taskLogLineKindEnumValues;
  static TaskLogLineKindEnum valueOf(String name) => _$taskLogLineKindEnumValueOf(name);
}

