//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/agent_browser_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_open_browser200_response.g.dart';

/// TasksOpenBrowser200Response
///
/// Properties:
/// * [ok] 
/// * [shown] 
/// * [url] 
/// * [browser] 
@BuiltValue()
abstract class TasksOpenBrowser200Response implements Built<TasksOpenBrowser200Response, TasksOpenBrowser200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'shown')
  bool get shown;

  @BuiltValueField(wireName: r'url')
  String? get url;

  @BuiltValueField(wireName: r'browser')
  AgentBrowserStatus? get browser;

  TasksOpenBrowser200Response._();

  factory TasksOpenBrowser200Response([void updates(TasksOpenBrowser200ResponseBuilder b)]) = _$TasksOpenBrowser200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksOpenBrowser200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksOpenBrowser200Response> get serializer => _$TasksOpenBrowser200ResponseSerializer();
}

class _$TasksOpenBrowser200ResponseSerializer implements PrimitiveSerializer<TasksOpenBrowser200Response> {
  @override
  final Iterable<Type> types = const [TasksOpenBrowser200Response, _$TasksOpenBrowser200Response];

  @override
  final String wireName = r'TasksOpenBrowser200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksOpenBrowser200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'shown';
    yield serializers.serialize(
      object.shown,
      specifiedType: const FullType(bool),
    );
    if (object.url != null) {
      yield r'url';
      yield serializers.serialize(
        object.url,
        specifiedType: const FullType(String),
      );
    }
    if (object.browser != null) {
      yield r'browser';
      yield serializers.serialize(
        object.browser,
        specifiedType: const FullType(AgentBrowserStatus),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksOpenBrowser200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksOpenBrowser200ResponseBuilder result,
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
        case r'shown':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.shown = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.url = valueDes;
          break;
        case r'browser':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AgentBrowserStatus),
          ) as AgentBrowserStatus?;
          if (valueDes == null) continue;
          result.browser.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksOpenBrowser200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksOpenBrowser200ResponseBuilder();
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


