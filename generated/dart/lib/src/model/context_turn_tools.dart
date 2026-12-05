//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_turn_tools.g.dart';

/// ContextTurnTools
///
/// Properties:
/// * [mcpServers] 
/// * [skills] 
@BuiltValue()
abstract class ContextTurnTools implements Built<ContextTurnTools, ContextTurnToolsBuilder> {
  @BuiltValueField(wireName: r'mcp_servers')
  BuiltList<String>? get mcpServers;

  @BuiltValueField(wireName: r'skills')
  BuiltList<String>? get skills;

  ContextTurnTools._();

  factory ContextTurnTools([void updates(ContextTurnToolsBuilder b)]) = _$ContextTurnTools;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextTurnToolsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextTurnTools> get serializer => _$ContextTurnToolsSerializer();
}

class _$ContextTurnToolsSerializer implements PrimitiveSerializer<ContextTurnTools> {
  @override
  final Iterable<Type> types = const [ContextTurnTools, _$ContextTurnTools];

  @override
  final String wireName = r'ContextTurnTools';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextTurnTools object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.mcpServers != null) {
      yield r'mcp_servers';
      yield serializers.serialize(
        object.mcpServers,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.skills != null) {
      yield r'skills';
      yield serializers.serialize(
        object.skills,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextTurnTools object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextTurnToolsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'mcp_servers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.mcpServers.replace(valueDes);
          break;
        case r'skills':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.skills.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextTurnTools deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextTurnToolsBuilder();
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


