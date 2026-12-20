//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_document_pictures.g.dart';

/// The pages that carry a picture, known from a PDF's first reading, and what became of them (`knowledge.pictures`).
///
/// Properties:
/// * [found] 
/// * [described] 
/// * [nothing] - Looked at, and nothing to say: a logo, a border.
/// * [failed] 
/// * [waiting] 
/// * [dropped] - Statements left out because a figure in them is not on the page.
/// * [unread] - The pages that ARE a picture and whose writing nobody has read: `3787-4007, 84`.
@BuiltValue()
abstract class KbDocumentPictures implements Built<KbDocumentPictures, KbDocumentPicturesBuilder> {
  @BuiltValueField(wireName: r'found')
  int get found;

  @BuiltValueField(wireName: r'described')
  int get described;

  /// Looked at, and nothing to say: a logo, a border.
  @BuiltValueField(wireName: r'nothing')
  int get nothing;

  @BuiltValueField(wireName: r'failed')
  int get failed;

  @BuiltValueField(wireName: r'waiting')
  int get waiting;

  /// Statements left out because a figure in them is not on the page.
  @BuiltValueField(wireName: r'dropped')
  int get dropped;

  /// The pages that ARE a picture and whose writing nobody has read: `3787-4007, 84`.
  @BuiltValueField(wireName: r'unread')
  String? get unread;

  KbDocumentPictures._();

  factory KbDocumentPictures([void updates(KbDocumentPicturesBuilder b)]) = _$KbDocumentPictures;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbDocumentPicturesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbDocumentPictures> get serializer => _$KbDocumentPicturesSerializer();
}

class _$KbDocumentPicturesSerializer implements PrimitiveSerializer<KbDocumentPictures> {
  @override
  final Iterable<Type> types = const [KbDocumentPictures, _$KbDocumentPictures];

  @override
  final String wireName = r'KbDocumentPictures';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbDocumentPictures object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'found';
    yield serializers.serialize(
      object.found,
      specifiedType: const FullType(int),
    );
    yield r'described';
    yield serializers.serialize(
      object.described,
      specifiedType: const FullType(int),
    );
    yield r'nothing';
    yield serializers.serialize(
      object.nothing,
      specifiedType: const FullType(int),
    );
    yield r'failed';
    yield serializers.serialize(
      object.failed,
      specifiedType: const FullType(int),
    );
    yield r'waiting';
    yield serializers.serialize(
      object.waiting,
      specifiedType: const FullType(int),
    );
    yield r'dropped';
    yield serializers.serialize(
      object.dropped,
      specifiedType: const FullType(int),
    );
    if (object.unread != null) {
      yield r'unread';
      yield serializers.serialize(
        object.unread,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbDocumentPictures object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbDocumentPicturesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'found':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.found = valueDes;
          break;
        case r'described':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.described = valueDes;
          break;
        case r'nothing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.nothing = valueDes;
          break;
        case r'failed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.failed = valueDes;
          break;
        case r'waiting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.waiting = valueDes;
          break;
        case r'dropped':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.dropped = valueDes;
          break;
        case r'unread':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.unread = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbDocumentPictures deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbDocumentPicturesBuilder();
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


