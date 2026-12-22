//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/context_turn_tools.dart';
import 'package:chatpanel/src/model/context_turn_bases_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/context_turn_folders_inner.dart';
import 'package:chatpanel/src/model/context_turn_closed.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_turn.g.dart';

/// ContextTurn
///
/// Properties:
/// * [ids] - The binders' members — searched first and only.
/// * [line] - One line for the hint on the last user message.
/// * [instructions] - The binders' instructions
/// * [bases] 
/// * [folders] - Folders on the caller's computer its refs point at — browsed by the turn's read-only file tools, never indexed.
/// * [closed] 
/// * [tools] 
/// * [names] 
/// * [contextIds] 
@BuiltValue()
abstract class ContextTurn implements Built<ContextTurn, ContextTurnBuilder> {
  /// The binders' members — searched first and only.
  @BuiltValueField(wireName: r'ids')
  BuiltList<String>? get ids;

  /// One line for the hint on the last user message.
  @BuiltValueField(wireName: r'line')
  String? get line;

  /// The binders' instructions
  @BuiltValueField(wireName: r'instructions')
  String? get instructions;

  @BuiltValueField(wireName: r'bases')
  BuiltList<ContextTurnBasesInner>? get bases;

  /// Folders on the caller's computer its refs point at — browsed by the turn's read-only file tools, never indexed.
  @BuiltValueField(wireName: r'folders')
  BuiltList<ContextTurnFoldersInner>? get folders;

  @BuiltValueField(wireName: r'closed')
  ContextTurnClosed? get closed;

  @BuiltValueField(wireName: r'tools')
  ContextTurnTools? get tools;

  @BuiltValueField(wireName: r'names')
  BuiltList<String>? get names;

  @BuiltValueField(wireName: r'contextIds')
  BuiltList<String>? get contextIds;

  ContextTurn._();

  factory ContextTurn([void updates(ContextTurnBuilder b)]) = _$ContextTurn;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextTurnBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextTurn> get serializer => _$ContextTurnSerializer();
}

class _$ContextTurnSerializer implements PrimitiveSerializer<ContextTurn> {
  @override
  final Iterable<Type> types = const [ContextTurn, _$ContextTurn];

  @override
  final String wireName = r'ContextTurn';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextTurn object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.ids != null) {
      yield r'ids';
      yield serializers.serialize(
        object.ids,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.line != null) {
      yield r'line';
      yield serializers.serialize(
        object.line,
        specifiedType: const FullType(String),
      );
    }
    if (object.instructions != null) {
      yield r'instructions';
      yield serializers.serialize(
        object.instructions,
        specifiedType: const FullType(String),
      );
    }
    if (object.bases != null) {
      yield r'bases';
      yield serializers.serialize(
        object.bases,
        specifiedType: const FullType(BuiltList, [FullType(ContextTurnBasesInner)]),
      );
    }
    if (object.folders != null) {
      yield r'folders';
      yield serializers.serialize(
        object.folders,
        specifiedType: const FullType(BuiltList, [FullType(ContextTurnFoldersInner)]),
      );
    }
    if (object.closed != null) {
      yield r'closed';
      yield serializers.serialize(
        object.closed,
        specifiedType: const FullType(ContextTurnClosed),
      );
    }
    if (object.tools != null) {
      yield r'tools';
      yield serializers.serialize(
        object.tools,
        specifiedType: const FullType(ContextTurnTools),
      );
    }
    if (object.names != null) {
      yield r'names';
      yield serializers.serialize(
        object.names,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.contextIds != null) {
      yield r'contextIds';
      yield serializers.serialize(
        object.contextIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextTurn object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextTurnBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.ids.replace(valueDes);
          break;
        case r'line':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.line = valueDes;
          break;
        case r'instructions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.instructions = valueDes;
          break;
        case r'bases':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ContextTurnBasesInner)]),
          ) as BuiltList<ContextTurnBasesInner>?;
          if (valueDes == null) continue;
          result.bases.replace(valueDes);
          break;
        case r'folders':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ContextTurnFoldersInner)]),
          ) as BuiltList<ContextTurnFoldersInner>?;
          if (valueDes == null) continue;
          result.folders.replace(valueDes);
          break;
        case r'closed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ContextTurnClosed),
          ) as ContextTurnClosed?;
          if (valueDes == null) continue;
          result.closed.replace(valueDes);
          break;
        case r'tools':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ContextTurnTools),
          ) as ContextTurnTools?;
          if (valueDes == null) continue;
          result.tools.replace(valueDes);
          break;
        case r'names':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.names.replace(valueDes);
          break;
        case r'contextIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.contextIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextTurn deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextTurnBuilder();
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


