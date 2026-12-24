//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ocr_page.g.dart';

/// OcrPage
///
/// Properties:
/// * [page] 
/// * [text] - Markdown, each table where it stood.
/// * [tables] - The page's tables as data: `rows` and `cols` (how many), `head` (how many rows are the heading) and `cells`, each `{ r, c, rs?, cs?, text }`.
/// * [error] - Why this page has no text.
@BuiltValue()
abstract class OcrPage implements Built<OcrPage, OcrPageBuilder> {
  @BuiltValueField(wireName: r'page')
  int get page;

  /// Markdown, each table where it stood.
  @BuiltValueField(wireName: r'text')
  String get text;

  /// The page's tables as data: `rows` and `cols` (how many), `head` (how many rows are the heading) and `cells`, each `{ r, c, rs?, cs?, text }`.
  @BuiltValueField(wireName: r'tables')
  BuiltList<BuiltMap<String, JsonObject?>>? get tables;

  /// Why this page has no text.
  @BuiltValueField(wireName: r'error')
  String? get error;

  OcrPage._();

  factory OcrPage([void updates(OcrPageBuilder b)]) = _$OcrPage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OcrPageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OcrPage> get serializer => _$OcrPageSerializer();
}

class _$OcrPageSerializer implements PrimitiveSerializer<OcrPage> {
  @override
  final Iterable<Type> types = const [OcrPage, _$OcrPage];

  @override
  final String wireName = r'OcrPage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OcrPage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    if (object.tables != null) {
      yield r'tables';
      yield serializers.serialize(
        object.tables,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    OcrPage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OcrPageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'tables':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.tables.replace(valueDes);
          break;
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.error = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OcrPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OcrPageBuilder();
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


