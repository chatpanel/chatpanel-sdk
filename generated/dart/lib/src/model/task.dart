//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/task_approvals.dart';
import 'package:chatpanel/src/model/task_turns_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/task_log_line.dart';
import 'package:chatpanel/src/model/task_browser.dart';
import 'package:chatpanel/src/model/task_ask.dart';
import 'package:chatpanel/src/model/task_summary.dart';
import 'package:built_value/json_object.dart';
import 'package:chatpanel/src/model/task_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task.g.dart';

/// The whole record (events agent-task.js), with its list row as `summary`.
///
/// Properties:
/// * [id] 
/// * [goal] 
/// * [title] 
/// * [status] 
/// * [result] 
/// * [reason] 
/// * [approvals] 
/// * [browser] 
/// * [sources] - Whose material the whole task answers from, since gateway 0.247.0 (`takes` lists `sources`): `mine-only` closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; `mine-first` looks in the person's material first; `web-first` leads with the web. Absent or empty: the person's setting, as it stands while the task runs. A caller other than the person's own client can only narrow it to `mine-only`, and a value that is not one of the three reads as `mine-only`. When it is absent the `x-chatpanel-sources` header of the request is read instead.
/// * [log] 
/// * [turns] - Gateway 0.228.0+: the exchanges before the one now, oldest first. `goal` stays the first request and `result` the latest answer.
/// * [ask] 
/// * [summary] 
@BuiltValue()
abstract class Task implements Built<Task, TaskBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'goal')
  String get goal;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'status')
  TaskStatus get status;
  // enum statusEnum {  queued,  running,  waiting,  paused,  done,  failed,  stopped,  };

  @BuiltValueField(wireName: r'result')
  String? get result;

  @BuiltValueField(wireName: r'reason')
  String? get reason;

  @BuiltValueField(wireName: r'approvals')
  TaskApprovals? get approvals;
  // enum approvalsEnum {  ask,  auto,  trust,  never,  };

  @BuiltValueField(wireName: r'browser')
  TaskBrowser? get browser;
  // enum browserEnum {  own,  separate,  };

  /// Whose material the whole task answers from, since gateway 0.247.0 (`takes` lists `sources`): `mine-only` closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; `mine-first` looks in the person's material first; `web-first` leads with the web. Absent or empty: the person's setting, as it stands while the task runs. A caller other than the person's own client can only narrow it to `mine-only`, and a value that is not one of the three reads as `mine-only`. When it is absent the `x-chatpanel-sources` header of the request is read instead.
  @BuiltValueField(wireName: r'sources')
  String? get sources;

  @BuiltValueField(wireName: r'log')
  BuiltList<TaskLogLine> get log;

  /// Gateway 0.228.0+: the exchanges before the one now, oldest first. `goal` stays the first request and `result` the latest answer.
  @BuiltValueField(wireName: r'turns')
  BuiltList<TaskTurnsInner>? get turns;

  @BuiltValueField(wireName: r'ask')
  TaskAsk? get ask;

  @BuiltValueField(wireName: r'summary')
  TaskSummary? get summary;

  Task._();

  factory Task([void updates(TaskBuilder b)]) = _$Task;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Task> get serializer => _$TaskSerializer();
}

class _$TaskSerializer implements PrimitiveSerializer<Task> {
  @override
  final Iterable<Type> types = const [Task, _$Task];

  @override
  final String wireName = r'Task';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Task object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'goal';
    yield serializers.serialize(
      object.goal,
      specifiedType: const FullType(String),
    );
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(TaskStatus),
    );
    if (object.result != null) {
      yield r'result';
      yield serializers.serialize(
        object.result,
        specifiedType: const FullType(String),
      );
    }
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
        specifiedType: const FullType(String),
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
    yield r'log';
    yield serializers.serialize(
      object.log,
      specifiedType: const FullType(BuiltList, [FullType(TaskLogLine)]),
    );
    if (object.turns != null) {
      yield r'turns';
      yield serializers.serialize(
        object.turns,
        specifiedType: const FullType(BuiltList, [FullType(TaskTurnsInner)]),
      );
    }
    if (object.ask != null) {
      yield r'ask';
      yield serializers.serialize(
        object.ask,
        specifiedType: const FullType(TaskAsk),
      );
    }
    if (object.summary != null) {
      yield r'summary';
      yield serializers.serialize(
        object.summary,
        specifiedType: const FullType(TaskSummary),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Task object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskBuilder result,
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
        case r'goal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.goal = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskStatus),
          ) as TaskStatus;
          result.status = valueDes;
          break;
        case r'result':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.result = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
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
        case r'log':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TaskLogLine)]),
          ) as BuiltList<TaskLogLine>;
          result.log.replace(valueDes);
          break;
        case r'turns':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(TaskTurnsInner)]),
          ) as BuiltList<TaskTurnsInner>?;
          if (valueDes == null) continue;
          result.turns.replace(valueDes);
          break;
        case r'ask':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskAsk),
          ) as TaskAsk?;
          if (valueDes == null) continue;
          result.ask.replace(valueDes);
          break;
        case r'summary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskSummary),
          ) as TaskSummary?;
          if (valueDes == null) continue;
          result.summary.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Task deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskBuilder();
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


