//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_catalog_summary.g.dart';

/// The catalog a base keeps, counted.
///
/// Properties:
/// * [id] 
/// * [version] 
/// * [title] 
/// * [groups] 
/// * [fields] 
/// * [core] 
@BuiltValue()
abstract class KbCatalogSummary implements Built<KbCatalogSummary, KbCatalogSummaryBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'version')
  String? get version;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'groups')
  int get groups;

  @BuiltValueField(wireName: r'fields')
  int get fields;

  @BuiltValueField(wireName: r'core')
  int get core;

  KbCatalogSummary._();

  factory KbCatalogSummary([void updates(KbCatalogSummaryBuilder b)]) = _$KbCatalogSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCatalogSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCatalogSummary> get serializer => _$KbCatalogSummarySerializer();
}

class _$KbCatalogSummarySerializer implements PrimitiveSerializer<KbCatalogSummary> {
  @override
  final Iterable<Type> types = const [KbCatalogSummary, _$KbCatalogSummary];

  @override
  final String wireName = r'KbCatalogSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCatalogSummary object, {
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
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'groups';
    yield serializers.serialize(
      object.groups,
      specifiedType: const FullType(int),
    );
    yield r'fields';
    yield serializers.serialize(
      object.fields,
      specifiedType: const FullType(int),
    );
    yield r'core';
    yield serializers.serialize(
      object.core,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCatalogSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCatalogSummaryBuilder result,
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
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'groups':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.groups = valueDes;
          break;
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.fields = valueDes;
          break;
        case r'core':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.core = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCatalogSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCatalogSummaryBuilder();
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


