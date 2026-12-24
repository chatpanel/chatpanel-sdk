//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/ocr_readers_readers_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ocr_readers.g.dart';

/// OcrReaders
///
/// Properties:
/// * [readers] 
/// * [default_] - What `auto` means now.
/// * [maxPages] - The most pages one call reads.
@BuiltValue()
abstract class OcrReaders implements Built<OcrReaders, OcrReadersBuilder> {
  @BuiltValueField(wireName: r'readers')
  BuiltList<OcrReadersReadersInner> get readers;

  /// What `auto` means now.
  @BuiltValueField(wireName: r'default')
  String? get default_;

  /// The most pages one call reads.
  @BuiltValueField(wireName: r'maxPages')
  int get maxPages;

  OcrReaders._();

  factory OcrReaders([void updates(OcrReadersBuilder b)]) = _$OcrReaders;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OcrReadersBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OcrReaders> get serializer => _$OcrReadersSerializer();
}

class _$OcrReadersSerializer implements PrimitiveSerializer<OcrReaders> {
  @override
  final Iterable<Type> types = const [OcrReaders, _$OcrReaders];

  @override
  final String wireName = r'OcrReaders';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OcrReaders object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'readers';
    yield serializers.serialize(
      object.readers,
      specifiedType: const FullType(BuiltList, [FullType(OcrReadersReadersInner)]),
    );
    if (object.default_ != null) {
      yield r'default';
      yield serializers.serialize(
        object.default_,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'maxPages';
    yield serializers.serialize(
      object.maxPages,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OcrReaders object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OcrReadersBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'readers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(OcrReadersReadersInner)]),
          ) as BuiltList<OcrReadersReadersInner>;
          result.readers.replace(valueDes);
          break;
        case r'default':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.default_ = valueDes;
          break;
        case r'maxPages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.maxPages = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OcrReaders deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OcrReadersBuilder();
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


