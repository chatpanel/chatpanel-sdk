//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_changes_schema_changed_inner.g.dart';

/// KbChangesSchemaChangedInner
///
/// Properties:
/// * [id] 
/// * [what] 
@BuiltValue()
abstract class KbChangesSchemaChangedInner implements Built<KbChangesSchemaChangedInner, KbChangesSchemaChangedInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'what')
  BuiltList<String>? get what;

  KbChangesSchemaChangedInner._();

  factory KbChangesSchemaChangedInner([void updates(KbChangesSchemaChangedInnerBuilder b)]) = _$KbChangesSchemaChangedInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesSchemaChangedInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChangesSchemaChangedInner> get serializer => _$KbChangesSchemaChangedInnerSerializer();
}

class _$KbChangesSchemaChangedInnerSerializer implements PrimitiveSerializer<KbChangesSchemaChangedInner> {
  @override
  final Iterable<Type> types = const [KbChangesSchemaChangedInner, _$KbChangesSchemaChangedInner];

  @override
  final String wireName = r'KbChangesSchemaChangedInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChangesSchemaChangedInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.what != null) {
      yield r'what';
      yield serializers.serialize(
        object.what,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChangesSchemaChangedInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbChangesSchemaChangedInnerBuilder result,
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
        case r'what':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.what.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbChangesSchemaChangedInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesSchemaChangedInnerBuilder();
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


