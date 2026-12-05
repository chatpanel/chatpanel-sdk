//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_turn_bases_inner.g.dart';

/// ContextTurnBasesInner
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [folder] 
@BuiltValue()
abstract class ContextTurnBasesInner implements Built<ContextTurnBasesInner, ContextTurnBasesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'folder')
  bool? get folder;

  ContextTurnBasesInner._();

  factory ContextTurnBasesInner([void updates(ContextTurnBasesInnerBuilder b)]) = _$ContextTurnBasesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextTurnBasesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextTurnBasesInner> get serializer => _$ContextTurnBasesInnerSerializer();
}

class _$ContextTurnBasesInnerSerializer implements PrimitiveSerializer<ContextTurnBasesInner> {
  @override
  final Iterable<Type> types = const [ContextTurnBasesInner, _$ContextTurnBasesInner];

  @override
  final String wireName = r'ContextTurnBasesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextTurnBasesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.folder != null) {
      yield r'folder';
      yield serializers.serialize(
        object.folder,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextTurnBasesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextTurnBasesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'folder':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.folder = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextTurnBasesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextTurnBasesInnerBuilder();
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


