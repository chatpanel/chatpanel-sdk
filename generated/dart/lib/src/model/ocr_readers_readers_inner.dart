//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ocr_readers_readers_inner.g.dart';

/// OcrReadersReadersInner
///
/// Properties:
/// * [id] - What `reader` takes.
/// * [label] 
/// * [where] 
/// * [kind] - `ocr` (a model made to read pages), `system` or `model` (a chat model that sees). More may come.
@BuiltValue()
abstract class OcrReadersReadersInner implements Built<OcrReadersReadersInner, OcrReadersReadersInnerBuilder> {
  /// What `reader` takes.
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'where')
  OcrReadersReadersInnerWhereEnum get where;
  // enum whereEnum {  device,  trusted,  any,  };

  /// `ocr` (a model made to read pages), `system` or `model` (a chat model that sees). More may come.
  @BuiltValueField(wireName: r'kind')
  String get kind;

  OcrReadersReadersInner._();

  factory OcrReadersReadersInner([void updates(OcrReadersReadersInnerBuilder b)]) = _$OcrReadersReadersInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OcrReadersReadersInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OcrReadersReadersInner> get serializer => _$OcrReadersReadersInnerSerializer();
}

class _$OcrReadersReadersInnerSerializer implements PrimitiveSerializer<OcrReadersReadersInner> {
  @override
  final Iterable<Type> types = const [OcrReadersReadersInner, _$OcrReadersReadersInner];

  @override
  final String wireName = r'OcrReadersReadersInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OcrReadersReadersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType(String),
      );
    }
    yield r'where';
    yield serializers.serialize(
      object.where,
      specifiedType: const FullType(OcrReadersReadersInnerWhereEnum),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OcrReadersReadersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OcrReadersReadersInnerBuilder result,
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
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        case r'where':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OcrReadersReadersInnerWhereEnum),
          ) as OcrReadersReadersInnerWhereEnum;
          result.where = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.kind = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OcrReadersReadersInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OcrReadersReadersInnerBuilder();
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


class OcrReadersReadersInnerWhereEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'device')
  static const OcrReadersReadersInnerWhereEnum device = _$ocrReadersReadersInnerWhereEnum_device;
  @BuiltValueEnumConst(wireName: r'trusted')
  static const OcrReadersReadersInnerWhereEnum trusted = _$ocrReadersReadersInnerWhereEnum_trusted;
  @BuiltValueEnumConst(wireName: r'any')
  static const OcrReadersReadersInnerWhereEnum any = _$ocrReadersReadersInnerWhereEnum_any;

  static Serializer<OcrReadersReadersInnerWhereEnum> get serializer => _$ocrReadersReadersInnerWhereEnumSerializer;

  const OcrReadersReadersInnerWhereEnum._(String name): super(name);

  static BuiltSet<OcrReadersReadersInnerWhereEnum> get values => _$ocrReadersReadersInnerWhereEnumValues;
  static OcrReadersReadersInnerWhereEnum valueOf(String name) => _$ocrReadersReadersInnerWhereEnumValueOf(name);
}

