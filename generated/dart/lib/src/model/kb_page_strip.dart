//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_page_strip_pages_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_page_strip.g.dart';

/// KbPageStrip
///
/// Properties:
/// * [doc] 
/// * [title] 
/// * [pages] 
@BuiltValue()
abstract class KbPageStrip implements Built<KbPageStrip, KbPageStripBuilder> {
  @BuiltValueField(wireName: r'doc')
  String get doc;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'pages')
  BuiltList<KbPageStripPagesInner> get pages;

  KbPageStrip._();

  factory KbPageStrip([void updates(KbPageStripBuilder b)]) = _$KbPageStrip;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbPageStripBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbPageStrip> get serializer => _$KbPageStripSerializer();
}

class _$KbPageStripSerializer implements PrimitiveSerializer<KbPageStrip> {
  @override
  final Iterable<Type> types = const [KbPageStrip, _$KbPageStrip];

  @override
  final String wireName = r'KbPageStrip';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbPageStrip object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'doc';
    yield serializers.serialize(
      object.doc,
      specifiedType: const FullType(String),
    );
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    yield r'pages';
    yield serializers.serialize(
      object.pages,
      specifiedType: const FullType(BuiltList, [FullType(KbPageStripPagesInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbPageStrip object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbPageStripBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'doc':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.doc = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbPageStripPagesInner)]),
          ) as BuiltList<KbPageStripPagesInner>;
          result.pages.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbPageStrip deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbPageStripBuilder();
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


