//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/context_turn_closed_bases_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/context_turn_folders_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_turn_closed.g.dart';

/// What it points at that this turn cannot reach (0.230.6): a knowledge base no longer on this gateway, a folder the caller named in `closed`.
///
/// Properties:
/// * [bases] 
/// * [folders] 
@BuiltValue()
abstract class ContextTurnClosed implements Built<ContextTurnClosed, ContextTurnClosedBuilder> {
  @BuiltValueField(wireName: r'bases')
  BuiltList<ContextTurnClosedBasesInner>? get bases;

  @BuiltValueField(wireName: r'folders')
  BuiltList<ContextTurnFoldersInner>? get folders;

  ContextTurnClosed._();

  factory ContextTurnClosed([void updates(ContextTurnClosedBuilder b)]) = _$ContextTurnClosed;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextTurnClosedBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextTurnClosed> get serializer => _$ContextTurnClosedSerializer();
}

class _$ContextTurnClosedSerializer implements PrimitiveSerializer<ContextTurnClosed> {
  @override
  final Iterable<Type> types = const [ContextTurnClosed, _$ContextTurnClosed];

  @override
  final String wireName = r'ContextTurnClosed';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextTurnClosed object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.bases != null) {
      yield r'bases';
      yield serializers.serialize(
        object.bases,
        specifiedType: const FullType(BuiltList, [FullType(ContextTurnClosedBasesInner)]),
      );
    }
    if (object.folders != null) {
      yield r'folders';
      yield serializers.serialize(
        object.folders,
        specifiedType: const FullType(BuiltList, [FullType(ContextTurnFoldersInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextTurnClosed object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextTurnClosedBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'bases':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ContextTurnClosedBasesInner)]),
          ) as BuiltList<ContextTurnClosedBasesInner>?;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextTurnClosed deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextTurnClosedBuilder();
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


