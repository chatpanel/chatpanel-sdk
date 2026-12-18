//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/task_choice.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_need.g.dart';

/// TaskNeed
///
/// Properties:
/// * [id] - Answer with this as needId.
/// * [kind] 
/// * [prompt] 
/// * [url] 
/// * [expiresAt] 
/// * [choices] 
@BuiltValue()
abstract class TaskNeed implements Built<TaskNeed, TaskNeedBuilder> {
  /// Answer with this as needId.
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'kind')
  TaskNeedKindEnum get kind;
  // enum kindEnum {  takeover,  approve,  question,  };

  @BuiltValueField(wireName: r'prompt')
  String get prompt;

  @BuiltValueField(wireName: r'url')
  String? get url;

  @BuiltValueField(wireName: r'expiresAt')
  int get expiresAt;

  @BuiltValueField(wireName: r'choices')
  BuiltList<TaskChoice>? get choices;

  TaskNeed._();

  factory TaskNeed([void updates(TaskNeedBuilder b)]) = _$TaskNeed;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskNeedBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskNeed> get serializer => _$TaskNeedSerializer();
}

class _$TaskNeedSerializer implements PrimitiveSerializer<TaskNeed> {
  @override
  final Iterable<Type> types = const [TaskNeed, _$TaskNeed];

  @override
  final String wireName = r'TaskNeed';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskNeed object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(TaskNeedKindEnum),
    );
    yield r'prompt';
    yield serializers.serialize(
      object.prompt,
      specifiedType: const FullType(String),
    );
    if (object.url != null) {
      yield r'url';
      yield serializers.serialize(
        object.url,
        specifiedType: const FullType(String),
      );
    }
    yield r'expiresAt';
    yield serializers.serialize(
      object.expiresAt,
      specifiedType: const FullType(int),
    );
    if (object.choices != null) {
      yield r'choices';
      yield serializers.serialize(
        object.choices,
        specifiedType: const FullType(BuiltList, [FullType(TaskChoice)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TaskNeed object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskNeedBuilder result,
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
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskNeedKindEnum),
          ) as TaskNeedKindEnum;
          result.kind = valueDes;
          break;
        case r'prompt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.prompt = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.url = valueDes;
          break;
        case r'expiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expiresAt = valueDes;
          break;
        case r'choices':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(TaskChoice)]),
          ) as BuiltList<TaskChoice>?;
          if (valueDes == null) continue;
          result.choices.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TaskNeed deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskNeedBuilder();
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


class TaskNeedKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'takeover')
  static const TaskNeedKindEnum takeover = _$taskNeedKindEnum_takeover;
  @BuiltValueEnumConst(wireName: r'approve')
  static const TaskNeedKindEnum approve = _$taskNeedKindEnum_approve;
  @BuiltValueEnumConst(wireName: r'question')
  static const TaskNeedKindEnum question = _$taskNeedKindEnum_question;

  static Serializer<TaskNeedKindEnum> get serializer => _$taskNeedKindEnumSerializer;

  const TaskNeedKindEnum._(String name): super(name);

  static BuiltSet<TaskNeedKindEnum> get values => _$taskNeedKindEnumValues;
  static TaskNeedKindEnum valueOf(String name) => _$taskNeedKindEnumValueOf(name);
}

