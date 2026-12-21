//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'agent_browser_status.g.dart';

/// AgentBrowserStatus
///
/// Properties:
/// * [available] - A Chromium-family browser is installed for tasks to use.
/// * [running] 
/// * [headless] 
/// * [tabs] 
/// * [reason] 
/// * [signIn] - Gateway 0.229.0+: the window opened for the person to sign in is still held open.
@BuiltValue()
abstract class AgentBrowserStatus implements Built<AgentBrowserStatus, AgentBrowserStatusBuilder> {
  /// A Chromium-family browser is installed for tasks to use.
  @BuiltValueField(wireName: r'available')
  bool? get available;

  @BuiltValueField(wireName: r'running')
  bool? get running;

  @BuiltValueField(wireName: r'headless')
  bool? get headless;

  @BuiltValueField(wireName: r'tabs')
  int? get tabs;

  @BuiltValueField(wireName: r'reason')
  String? get reason;

  /// Gateway 0.229.0+: the window opened for the person to sign in is still held open.
  @BuiltValueField(wireName: r'signIn')
  bool? get signIn;

  AgentBrowserStatus._();

  factory AgentBrowserStatus([void updates(AgentBrowserStatusBuilder b)]) = _$AgentBrowserStatus;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AgentBrowserStatusBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AgentBrowserStatus> get serializer => _$AgentBrowserStatusSerializer();
}

class _$AgentBrowserStatusSerializer implements PrimitiveSerializer<AgentBrowserStatus> {
  @override
  final Iterable<Type> types = const [AgentBrowserStatus, _$AgentBrowserStatus];

  @override
  final String wireName = r'AgentBrowserStatus';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AgentBrowserStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.available != null) {
      yield r'available';
      yield serializers.serialize(
        object.available,
        specifiedType: const FullType(bool),
      );
    }
    if (object.running != null) {
      yield r'running';
      yield serializers.serialize(
        object.running,
        specifiedType: const FullType(bool),
      );
    }
    if (object.headless != null) {
      yield r'headless';
      yield serializers.serialize(
        object.headless,
        specifiedType: const FullType(bool),
      );
    }
    if (object.tabs != null) {
      yield r'tabs';
      yield serializers.serialize(
        object.tabs,
        specifiedType: const FullType(int),
      );
    }
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
        specifiedType: const FullType(String),
      );
    }
    if (object.signIn != null) {
      yield r'signIn';
      yield serializers.serialize(
        object.signIn,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AgentBrowserStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AgentBrowserStatusBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.available = valueDes;
          break;
        case r'running':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.running = valueDes;
          break;
        case r'headless':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.headless = valueDes;
          break;
        case r'tabs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.tabs = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        case r'signIn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.signIn = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AgentBrowserStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AgentBrowserStatusBuilder();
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


