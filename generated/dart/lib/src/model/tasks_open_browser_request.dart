//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_open_browser_request.g.dart';

/// TasksOpenBrowserRequest
///
/// Properties:
/// * [url] - An https:// (or http://) address to open; blank opens an empty page.
@BuiltValue()
abstract class TasksOpenBrowserRequest implements Built<TasksOpenBrowserRequest, TasksOpenBrowserRequestBuilder> {
  /// An https:// (or http://) address to open; blank opens an empty page.
  @BuiltValueField(wireName: r'url')
  String? get url;

  TasksOpenBrowserRequest._();

  factory TasksOpenBrowserRequest([void updates(TasksOpenBrowserRequestBuilder b)]) = _$TasksOpenBrowserRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksOpenBrowserRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksOpenBrowserRequest> get serializer => _$TasksOpenBrowserRequestSerializer();
}

class _$TasksOpenBrowserRequestSerializer implements PrimitiveSerializer<TasksOpenBrowserRequest> {
  @override
  final Iterable<Type> types = const [TasksOpenBrowserRequest, _$TasksOpenBrowserRequest];

  @override
  final String wireName = r'TasksOpenBrowserRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksOpenBrowserRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.url != null) {
      yield r'url';
      yield serializers.serialize(
        object.url,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksOpenBrowserRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksOpenBrowserRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.url = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksOpenBrowserRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksOpenBrowserRequestBuilder();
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


