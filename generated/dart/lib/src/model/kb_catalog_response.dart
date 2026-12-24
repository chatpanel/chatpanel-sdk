//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_catalog.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_catalog_response.g.dart';

/// KbCatalogResponse
///
/// Properties:
/// * [catalog] 
@BuiltValue()
abstract class KbCatalogResponse implements Built<KbCatalogResponse, KbCatalogResponseBuilder> {
  @BuiltValueField(wireName: r'catalog')
  KbCatalog? get catalog;

  KbCatalogResponse._();

  factory KbCatalogResponse([void updates(KbCatalogResponseBuilder b)]) = _$KbCatalogResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCatalogResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCatalogResponse> get serializer => _$KbCatalogResponseSerializer();
}

class _$KbCatalogResponseSerializer implements PrimitiveSerializer<KbCatalogResponse> {
  @override
  final Iterable<Type> types = const [KbCatalogResponse, _$KbCatalogResponse];

  @override
  final String wireName = r'KbCatalogResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCatalogResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'catalog';
    yield object.catalog == null ? null : serializers.serialize(
      object.catalog,
      specifiedType: const FullType.nullable(KbCatalog),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCatalogResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCatalogResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'catalog':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbCatalog),
          ) as KbCatalog?;
          if (valueDes == null) continue;
          result.catalog.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCatalogResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCatalogResponseBuilder();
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


