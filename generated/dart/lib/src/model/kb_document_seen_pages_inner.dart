//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_document_seen_pages_inner.g.dart';

/// KbDocumentSeenPagesInner
///
/// Properties:
/// * [page] 
/// * [shared] - Of the words OCR read there, the share the model's page has too (0 to 1).
/// * [witness] - How many words OCR read. With few, nothing speaks for or against the page.
@BuiltValue()
abstract class KbDocumentSeenPagesInner implements Built<KbDocumentSeenPagesInner, KbDocumentSeenPagesInnerBuilder> {
  @BuiltValueField(wireName: r'page')
  int get page;

  /// Of the words OCR read there, the share the model's page has too (0 to 1).
  @BuiltValueField(wireName: r'shared')
  num get shared;

  /// How many words OCR read. With few, nothing speaks for or against the page.
  @BuiltValueField(wireName: r'witness')
  int get witness;

  KbDocumentSeenPagesInner._();

  factory KbDocumentSeenPagesInner([void updates(KbDocumentSeenPagesInnerBuilder b)]) = _$KbDocumentSeenPagesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbDocumentSeenPagesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbDocumentSeenPagesInner> get serializer => _$KbDocumentSeenPagesInnerSerializer();
}

class _$KbDocumentSeenPagesInnerSerializer implements PrimitiveSerializer<KbDocumentSeenPagesInner> {
  @override
  final Iterable<Type> types = const [KbDocumentSeenPagesInner, _$KbDocumentSeenPagesInner];

  @override
  final String wireName = r'KbDocumentSeenPagesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbDocumentSeenPagesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    yield r'shared';
    yield serializers.serialize(
      object.shared,
      specifiedType: const FullType(num),
    );
    yield r'witness';
    yield serializers.serialize(
      object.witness,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbDocumentSeenPagesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbDocumentSeenPagesInnerBuilder result,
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
        case r'shared':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.shared = valueDes;
          break;
        case r'witness':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.witness = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbDocumentSeenPagesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbDocumentSeenPagesInnerBuilder();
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


