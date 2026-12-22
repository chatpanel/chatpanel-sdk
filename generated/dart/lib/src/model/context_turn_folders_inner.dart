//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_turn_folders_inner.g.dart';

/// ContextTurnFoldersInner
///
/// Properties:
/// * [key] 
/// * [name] 
/// * [path] 
@BuiltValue()
abstract class ContextTurnFoldersInner implements Built<ContextTurnFoldersInner, ContextTurnFoldersInnerBuilder> {
  @BuiltValueField(wireName: r'key')
  String? get key;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'path')
  String? get path;

  ContextTurnFoldersInner._();

  factory ContextTurnFoldersInner([void updates(ContextTurnFoldersInnerBuilder b)]) = _$ContextTurnFoldersInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextTurnFoldersInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextTurnFoldersInner> get serializer => _$ContextTurnFoldersInnerSerializer();
}

class _$ContextTurnFoldersInnerSerializer implements PrimitiveSerializer<ContextTurnFoldersInner> {
  @override
  final Iterable<Type> types = const [ContextTurnFoldersInner, _$ContextTurnFoldersInner];

  @override
  final String wireName = r'ContextTurnFoldersInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextTurnFoldersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.key != null) {
      yield r'key';
      yield serializers.serialize(
        object.key,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.path != null) {
      yield r'path';
      yield serializers.serialize(
        object.path,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextTurnFoldersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextTurnFoldersInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.key = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.path = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextTurnFoldersInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextTurnFoldersInnerBuilder();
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


