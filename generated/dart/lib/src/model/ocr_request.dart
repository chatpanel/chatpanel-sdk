//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ocr_request.g.dart';

/// OcrRequest
///
/// Properties:
/// * [name] - The file name; the bytes decide what it is.
/// * [data] - The PDF or image, base64. At most 64 MB decoded.
/// * [pages] - Which pages, 1-based. Absent: the first ones.
/// * [reader] - `auto` (the default), `system`, or a reader's `id`.
/// * [cloud] - `true` allows a reader outside this machine and network to be sent the page.
@BuiltValue()
abstract class OcrRequest implements Built<OcrRequest, OcrRequestBuilder> {
  /// The file name; the bytes decide what it is.
  @BuiltValueField(wireName: r'name')
  String? get name;

  /// The PDF or image, base64. At most 64 MB decoded.
  @BuiltValueField(wireName: r'data')
  String get data;

  /// Which pages, 1-based. Absent: the first ones.
  @BuiltValueField(wireName: r'pages')
  BuiltList<int>? get pages;

  /// `auto` (the default), `system`, or a reader's `id`.
  @BuiltValueField(wireName: r'reader')
  String? get reader;

  /// `true` allows a reader outside this machine and network to be sent the page.
  @BuiltValueField(wireName: r'cloud')
  bool? get cloud;

  OcrRequest._();

  factory OcrRequest([void updates(OcrRequestBuilder b)]) = _$OcrRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OcrRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OcrRequest> get serializer => _$OcrRequestSerializer();
}

class _$OcrRequestSerializer implements PrimitiveSerializer<OcrRequest> {
  @override
  final Iterable<Type> types = const [OcrRequest, _$OcrRequest];

  @override
  final String wireName = r'OcrRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OcrRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(String),
    );
    if (object.pages != null) {
      yield r'pages';
      yield serializers.serialize(
        object.pages,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
    if (object.reader != null) {
      yield r'reader';
      yield serializers.serialize(
        object.reader,
        specifiedType: const FullType(String),
      );
    }
    if (object.cloud != null) {
      yield r'cloud';
      yield serializers.serialize(
        object.cloud,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    OcrRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OcrRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.data = valueDes;
          break;
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
          if (valueDes == null) continue;
          result.pages.replace(valueDes);
          break;
        case r'reader':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reader = valueDes;
          break;
        case r'cloud':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.cloud = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OcrRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OcrRequestBuilder();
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


