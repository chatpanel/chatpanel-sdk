//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_catalog_group.g.dart';

/// KbCatalogGroup
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [role] - Who reads these fields.
/// * [roleTitle] 
/// * [guide] - How to read this group's fields.
@BuiltValue()
abstract class KbCatalogGroup implements Built<KbCatalogGroup, KbCatalogGroupBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String? get title;

  /// Who reads these fields.
  @BuiltValueField(wireName: r'role')
  String? get role;

  @BuiltValueField(wireName: r'roleTitle')
  String? get roleTitle;

  /// How to read this group's fields.
  @BuiltValueField(wireName: r'guide')
  String? get guide;

  KbCatalogGroup._();

  factory KbCatalogGroup([void updates(KbCatalogGroupBuilder b)]) = _$KbCatalogGroup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCatalogGroupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCatalogGroup> get serializer => _$KbCatalogGroupSerializer();
}

class _$KbCatalogGroupSerializer implements PrimitiveSerializer<KbCatalogGroup> {
  @override
  final Iterable<Type> types = const [KbCatalogGroup, _$KbCatalogGroup];

  @override
  final String wireName = r'KbCatalogGroup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCatalogGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.role != null) {
      yield r'role';
      yield serializers.serialize(
        object.role,
        specifiedType: const FullType(String),
      );
    }
    if (object.roleTitle != null) {
      yield r'roleTitle';
      yield serializers.serialize(
        object.roleTitle,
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
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCatalogGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCatalogGroupBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.role = valueDes;
          break;
        case r'roleTitle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.roleTitle = valueDes;
          break;
        case r'guide':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.guide = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCatalogGroup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCatalogGroupBuilder();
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


