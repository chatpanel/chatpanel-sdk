//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_changes_schema_changed_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_changes_schema.g.dart';

/// KbChangesSchema
///
/// Properties:
/// * [added] 
/// * [removed] 
/// * [changed] 
/// * [same] 
@BuiltValue()
abstract class KbChangesSchema implements Built<KbChangesSchema, KbChangesSchemaBuilder> {
  @BuiltValueField(wireName: r'added')
  BuiltList<String>? get added;

  @BuiltValueField(wireName: r'removed')
  BuiltList<String>? get removed;

  @BuiltValueField(wireName: r'changed')
  BuiltList<KbChangesSchemaChangedInner>? get changed;

  @BuiltValueField(wireName: r'same')
  BuiltList<String>? get same;

  KbChangesSchema._();

  factory KbChangesSchema([void updates(KbChangesSchemaBuilder b)]) = _$KbChangesSchema;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesSchemaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChangesSchema> get serializer => _$KbChangesSchemaSerializer();
}

class _$KbChangesSchemaSerializer implements PrimitiveSerializer<KbChangesSchema> {
  @override
  final Iterable<Type> types = const [KbChangesSchema, _$KbChangesSchema];

  @override
  final String wireName = r'KbChangesSchema';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChangesSchema object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.added != null) {
      yield r'added';
      yield serializers.serialize(
        object.added,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.removed != null) {
      yield r'removed';
      yield serializers.serialize(
        object.removed,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.changed != null) {
      yield r'changed';
      yield serializers.serialize(
        object.changed,
        specifiedType: const FullType(BuiltList, [FullType(KbChangesSchemaChangedInner)]),
      );
    }
    if (object.same != null) {
      yield r'same';
      yield serializers.serialize(
        object.same,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChangesSchema object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbChangesSchemaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'added':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.added.replace(valueDes);
          break;
        case r'removed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.removed.replace(valueDes);
          break;
        case r'changed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbChangesSchemaChangedInner)]),
          ) as BuiltList<KbChangesSchemaChangedInner>?;
          if (valueDes == null) continue;
          result.changed.replace(valueDes);
          break;
        case r'same':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.same.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbChangesSchema deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesSchemaBuilder();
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


