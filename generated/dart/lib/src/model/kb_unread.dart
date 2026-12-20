//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_unread.g.dart';

/// A document's pages that are a picture — a scan, a map sheet with a caption — whose writing is in no passage.
///
/// Properties:
/// * [doc] 
/// * [title] 
/// * [n] - How many pages.
/// * [pages] - Which, the longest runs first: `3787-4007, 84`; ends in `…` when cut.
@BuiltValue()
abstract class KbUnread implements Built<KbUnread, KbUnreadBuilder> {
  @BuiltValueField(wireName: r'doc')
  String get doc;

  @BuiltValueField(wireName: r'title')
  String get title;

  /// How many pages.
  @BuiltValueField(wireName: r'n')
  int get n;

  /// Which, the longest runs first: `3787-4007, 84`; ends in `…` when cut.
  @BuiltValueField(wireName: r'pages')
  String get pages;

  KbUnread._();

  factory KbUnread([void updates(KbUnreadBuilder b)]) = _$KbUnread;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbUnreadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbUnread> get serializer => _$KbUnreadSerializer();
}

class _$KbUnreadSerializer implements PrimitiveSerializer<KbUnread> {
  @override
  final Iterable<Type> types = const [KbUnread, _$KbUnread];

  @override
  final String wireName = r'KbUnread';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbUnread object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'doc';
    yield serializers.serialize(
      object.doc,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'n';
    yield serializers.serialize(
      object.n,
      specifiedType: const FullType(int),
    );
    yield r'pages';
    yield serializers.serialize(
      object.pages,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbUnread object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbUnreadBuilder result,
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
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.n = valueDes;
          break;
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.pages = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbUnread deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbUnreadBuilder();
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


