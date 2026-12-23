//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/task_summary.dart';
import 'package:chatpanel/src/model/agent_browser_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_list200_response.g.dart';

/// TasksList200Response
///
/// Properties:
/// * [ok] 
/// * [tasks] 
/// * [browser] 
/// * [takes] - What a task started here can be given besides its goal: `pages` · `earlier` · `bases` · `agent` (the caller may have the person's coding agent run it) · `sources` (since gateway 0.247.0). Read it before sending one of these — a gateway that does not name it drops the field.
@BuiltValue()
abstract class TasksList200Response implements Built<TasksList200Response, TasksList200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'tasks')
  BuiltList<TaskSummary> get tasks;

  @BuiltValueField(wireName: r'browser')
  AgentBrowserStatus? get browser;

  /// What a task started here can be given besides its goal: `pages` · `earlier` · `bases` · `agent` (the caller may have the person's coding agent run it) · `sources` (since gateway 0.247.0). Read it before sending one of these — a gateway that does not name it drops the field.
  @BuiltValueField(wireName: r'takes')
  BuiltList<String>? get takes;

  TasksList200Response._();

  factory TasksList200Response([void updates(TasksList200ResponseBuilder b)]) = _$TasksList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksList200Response> get serializer => _$TasksList200ResponseSerializer();
}

class _$TasksList200ResponseSerializer implements PrimitiveSerializer<TasksList200Response> {
  @override
  final Iterable<Type> types = const [TasksList200Response, _$TasksList200Response];

  @override
  final String wireName = r'TasksList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'tasks';
    yield serializers.serialize(
      object.tasks,
      specifiedType: const FullType(BuiltList, [FullType(TaskSummary)]),
    );
    if (object.browser != null) {
      yield r'browser';
      yield serializers.serialize(
        object.browser,
        specifiedType: const FullType(AgentBrowserStatus),
      );
    }
    if (object.takes != null) {
      yield r'takes';
      yield serializers.serialize(
        object.takes,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksList200ResponseBuilder result,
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
        case r'tasks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TaskSummary)]),
          ) as BuiltList<TaskSummary>;
          result.tasks.replace(valueDes);
          break;
        case r'browser':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AgentBrowserStatus),
          ) as AgentBrowserStatus?;
          if (valueDes == null) continue;
          result.browser.replace(valueDes);
          break;
        case r'takes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.takes.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksList200ResponseBuilder();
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


