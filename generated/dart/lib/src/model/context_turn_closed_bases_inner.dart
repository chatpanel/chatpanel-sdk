//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_turn_closed_bases_inner.g.dart';

/// ContextTurnClosedBasesInner
///
/// Properties:
/// * [id] 
/// * [title] 
@BuiltValue()
abstract class ContextTurnClosedBasesInner implements Built<ContextTurnClosedBasesInner, ContextTurnClosedBasesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'title')
  String? get title;

  ContextTurnClosedBasesInner._();

  factory ContextTurnClosedBasesInner([void updates(ContextTurnClosedBasesInnerBuilder b)]) = _$ContextTurnClosedBasesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextTurnClosedBasesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextTurnClosedBasesInner> get serializer => _$ContextTurnClosedBasesInnerSerializer();
}

class _$ContextTurnClosedBasesInnerSerializer implements PrimitiveSerializer<ContextTurnClosedBasesInner> {
  @override
  final Iterable<Type> types = const [ContextTurnClosedBasesInner, _$ContextTurnClosedBasesInner];

  @override
  final String wireName = r'ContextTurnClosedBasesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextTurnClosedBasesInner object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextTurnClosedBasesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextTurnClosedBasesInnerBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextTurnClosedBasesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextTurnClosedBasesInnerBuilder();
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


