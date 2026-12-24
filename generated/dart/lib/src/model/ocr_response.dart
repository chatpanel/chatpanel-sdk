//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/ocr_page.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ocr_response.g.dart';

/// OcrResponse
///
/// Properties:
/// * [hash] - SHA-256 of the bytes.
/// * [reader] - Who read.
/// * [where] - Where it runs.
/// * [of_] - How many pages the document has.
/// * [pages] 
/// * [ms] 
@BuiltValue()
abstract class OcrResponse implements Built<OcrResponse, OcrResponseBuilder> {
  /// SHA-256 of the bytes.
  @BuiltValueField(wireName: r'hash')
  String get hash;

  /// Who read.
  @BuiltValueField(wireName: r'reader')
  String get reader;

  /// Where it runs.
  @BuiltValueField(wireName: r'where')
  OcrResponseWhereEnum get where;
  // enum whereEnum {  device,  trusted,  any,  };

  /// How many pages the document has.
  @BuiltValueField(wireName: r'of')
  int get of_;

  @BuiltValueField(wireName: r'pages')
  BuiltList<OcrPage> get pages;

  @BuiltValueField(wireName: r'ms')
  num get ms;

  OcrResponse._();

  factory OcrResponse([void updates(OcrResponseBuilder b)]) = _$OcrResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OcrResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OcrResponse> get serializer => _$OcrResponseSerializer();
}

class _$OcrResponseSerializer implements PrimitiveSerializer<OcrResponse> {
  @override
  final Iterable<Type> types = const [OcrResponse, _$OcrResponse];

  @override
  final String wireName = r'OcrResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OcrResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'hash';
    yield serializers.serialize(
      object.hash,
      specifiedType: const FullType(String),
    );
    yield r'reader';
    yield serializers.serialize(
      object.reader,
      specifiedType: const FullType(String),
    );
    yield r'where';
    yield serializers.serialize(
      object.where,
      specifiedType: const FullType(OcrResponseWhereEnum),
    );
    yield r'of';
    yield serializers.serialize(
      object.of_,
      specifiedType: const FullType(int),
    );
    yield r'pages';
    yield serializers.serialize(
      object.pages,
      specifiedType: const FullType(BuiltList, [FullType(OcrPage)]),
    );
    yield r'ms';
    yield serializers.serialize(
      object.ms,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OcrResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OcrResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'hash':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.hash = valueDes;
          break;
        case r'reader':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reader = valueDes;
          break;
        case r'where':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OcrResponseWhereEnum),
          ) as OcrResponseWhereEnum;
          result.where = valueDes;
          break;
        case r'of':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.of_ = valueDes;
          break;
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(OcrPage)]),
          ) as BuiltList<OcrPage>;
          result.pages.replace(valueDes);
          break;
        case r'ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.ms = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OcrResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OcrResponseBuilder();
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


/// Where it runs.
class OcrResponseWhereEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'device')
  static const OcrResponseWhereEnum device = _$ocrResponseWhereEnum_device;
  @BuiltValueEnumConst(wireName: r'trusted')
  static const OcrResponseWhereEnum trusted = _$ocrResponseWhereEnum_trusted;
  @BuiltValueEnumConst(wireName: r'any')
  static const OcrResponseWhereEnum any = _$ocrResponseWhereEnum_any;

  static Serializer<OcrResponseWhereEnum> get serializer => _$ocrResponseWhereEnumSerializer;

  const OcrResponseWhereEnum._(String name): super(name);

  static BuiltSet<OcrResponseWhereEnum> get values => _$ocrResponseWhereEnumValues;
  static OcrResponseWhereEnum valueOf(String name) => _$ocrResponseWhereEnumValueOf(name);
}

