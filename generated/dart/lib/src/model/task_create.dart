//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/task_approvals.dart';
import 'package:chatpanel/src/model/task_create_budget.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/task_browser.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_create.g.dart';

/// TaskCreate
///
/// Properties:
/// * [goal] - The person's own words.
/// * [model] - The model to run it with; absent means the gateway's tasks.model.
/// * [from] 
/// * [approvals] 
/// * [browser] 
/// * [sources] - Whose material the whole task answers from, since gateway 0.247.0 (`takes` lists `sources`): `mine-only` closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; `mine-first` looks in the person's material first; `web-first` leads with the web. Absent or empty: the person's setting, as it stands while the task runs. A caller other than the person's own client can only narrow it to `mine-only`, and a value that is not one of the three reads as `mine-only`. When it is absent the `x-chatpanel-sources` header of the request is read instead.
/// * [budget] 
@BuiltValue()
abstract class TaskCreate implements Built<TaskCreate, TaskCreateBuilder> {
  /// The person's own words.
  @BuiltValueField(wireName: r'goal')
  String get goal;

  /// The model to run it with; absent means the gateway's tasks.model.
  @BuiltValueField(wireName: r'model')
  String? get model;

  @BuiltValueField(wireName: r'from')
  TaskCreateFromEnum? get from;
  // enum fromEnum {  panel,  desktop,  cli,  channel,  schedule,  mcp,  };

  @BuiltValueField(wireName: r'approvals')
  TaskApprovals? get approvals;
  // enum approvalsEnum {  ask,  auto,  trust,  never,  };

  @BuiltValueField(wireName: r'browser')
  TaskBrowser? get browser;
  // enum browserEnum {  own,  separate,  };

  /// Whose material the whole task answers from, since gateway 0.247.0 (`takes` lists `sources`): `mine-only` closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; `mine-first` looks in the person's material first; `web-first` leads with the web. Absent or empty: the person's setting, as it stands while the task runs. A caller other than the person's own client can only narrow it to `mine-only`, and a value that is not one of the three reads as `mine-only`. When it is absent the `x-chatpanel-sources` header of the request is read instead.
  @BuiltValueField(wireName: r'sources')
  String? get sources;

  @BuiltValueField(wireName: r'budget')
  TaskCreateBudget? get budget;

  TaskCreate._();

  factory TaskCreate([void updates(TaskCreateBuilder b)]) = _$TaskCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskCreateBuilder b) => b
      ..from = TaskCreateFromEnum.valueOf('panel');

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskCreate> get serializer => _$TaskCreateSerializer();
}

class _$TaskCreateSerializer implements PrimitiveSerializer<TaskCreate> {
  @override
  final Iterable<Type> types = const [TaskCreate, _$TaskCreate];

  @override
  final String wireName = r'TaskCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'goal';
    yield serializers.serialize(
      object.goal,
      specifiedType: const FullType(String),
    );
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType(String),
      );
    }
    if (object.from != null) {
      yield r'from';
      yield serializers.serialize(
        object.from,
        specifiedType: const FullType(TaskCreateFromEnum),
      );
    }
    if (object.approvals != null) {
      yield r'approvals';
      yield serializers.serialize(
        object.approvals,
        specifiedType: const FullType(TaskApprovals),
      );
    }
    if (object.browser != null) {
      yield r'browser';
      yield serializers.serialize(
        object.browser,
        specifiedType: const FullType(TaskBrowser),
      );
    }
    if (object.sources != null) {
      yield r'sources';
      yield serializers.serialize(
        object.sources,
        specifiedType: const FullType(String),
      );
    }
    if (object.budget != null) {
      yield r'budget';
      yield serializers.serialize(
        object.budget,
        specifiedType: const FullType(TaskCreateBudget),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TaskCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'goal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.goal = valueDes;
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskCreateFromEnum),
          ) as TaskCreateFromEnum?;
          if (valueDes == null) continue;
          result.from = valueDes;
          break;
        case r'approvals':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskApprovals),
          ) as TaskApprovals?;
          if (valueDes == null) continue;
          result.approvals = valueDes;
          break;
        case r'browser':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskBrowser),
          ) as TaskBrowser?;
          if (valueDes == null) continue;
          result.browser = valueDes;
          break;
        case r'sources':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sources = valueDes;
          break;
        case r'budget':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskCreateBudget),
          ) as TaskCreateBudget?;
          if (valueDes == null) continue;
          result.budget.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TaskCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskCreateBuilder();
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


class TaskCreateFromEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'panel')
  static const TaskCreateFromEnum panel = _$taskCreateFromEnum_panel;
  @BuiltValueEnumConst(wireName: r'desktop')
  static const TaskCreateFromEnum desktop = _$taskCreateFromEnum_desktop;
  @BuiltValueEnumConst(wireName: r'cli')
  static const TaskCreateFromEnum cli = _$taskCreateFromEnum_cli;
  @BuiltValueEnumConst(wireName: r'channel')
  static const TaskCreateFromEnum channel = _$taskCreateFromEnum_channel;
  @BuiltValueEnumConst(wireName: r'schedule')
  static const TaskCreateFromEnum schedule = _$taskCreateFromEnum_schedule;
  @BuiltValueEnumConst(wireName: r'mcp')
  static const TaskCreateFromEnum mcp = _$taskCreateFromEnum_mcp;

  static Serializer<TaskCreateFromEnum> get serializer => _$taskCreateFromEnumSerializer;

  const TaskCreateFromEnum._(String name): super(name);

  static BuiltSet<TaskCreateFromEnum> get values => _$taskCreateFromEnumValues;
  static TaskCreateFromEnum valueOf(String name) => _$taskCreateFromEnumValueOf(name);
}

