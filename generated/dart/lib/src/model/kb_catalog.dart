//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_catalog_field.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_catalog_group.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_catalog.g.dart';

/// The facts a base is read for. A key not named here is dropped. An empty object clears the catalog.
///
/// Properties:
/// * [id] 
/// * [version] 
/// * [title] 
/// * [guide] - How to read these documents, told to the model with every field.
/// * [groups] 
/// * [fields] 
@BuiltValue()
abstract class KbCatalog implements Built<KbCatalog, KbCatalogBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'version')
  String? get version;

  @BuiltValueField(wireName: r'title')
  String? get title;

  /// How to read these documents, told to the model with every field.
  @BuiltValueField(wireName: r'guide')
  String? get guide;

  @BuiltValueField(wireName: r'groups')
  BuiltList<KbCatalogGroup>? get groups;

  @BuiltValueField(wireName: r'fields')
  BuiltList<KbCatalogField>? get fields;

  KbCatalog._();

  factory KbCatalog([void updates(KbCatalogBuilder b)]) = _$KbCatalog;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCatalogBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCatalog> get serializer => _$KbCatalogSerializer();
}

class _$KbCatalogSerializer implements PrimitiveSerializer<KbCatalog> {
  @override
  final Iterable<Type> types = const [KbCatalog, _$KbCatalog];

  @override
  final String wireName = r'KbCatalog';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCatalog object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.version != null) {
      yield r'version';
      yield serializers.serialize(
        object.version,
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
    if (object.guide != null) {
      yield r'guide';
      yield serializers.serialize(
        object.guide,
        specifiedType: const FullType(String),
      );
    }
    if (object.groups != null) {
      yield r'groups';
      yield serializers.serialize(
        object.groups,
        specifiedType: const FullType(BuiltList, [FullType(KbCatalogGroup)]),
      );
    }
    if (object.fields != null) {
      yield r'fields';
      yield serializers.serialize(
        object.fields,
        specifiedType: const FullType(BuiltList, [FullType(KbCatalogField)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCatalog object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCatalogBuilder result,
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
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.version = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'guide':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.guide = valueDes;
          break;
        case r'groups':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbCatalogGroup)]),
          ) as BuiltList<KbCatalogGroup>?;
          if (valueDes == null) continue;
          result.groups.replace(valueDes);
          break;
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbCatalogField)]),
          ) as BuiltList<KbCatalogField>?;
          if (valueDes == null) continue;
          result.fields.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCatalog deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCatalogBuilder();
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


