//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_word_count_forms_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_word_count.g.dart';

/// KbWordCount
///
/// Properties:
/// * [word] 
/// * [places] - How often it stands in the passages.
/// * [pages] - On how many pages.
/// * [true_] - The first of those pages.
/// * [forms] - The word with what is joined to it (`LR3`, `LR3-40 (M)`), the most frequent first.
/// * [more] - Forms not listed.
@BuiltValue()
abstract class KbWordCount implements Built<KbWordCount, KbWordCountBuilder> {
  @BuiltValueField(wireName: r'word')
  String get word;

  /// How often it stands in the passages.
  @BuiltValueField(wireName: r'places')
  int get places;

  /// On how many pages.
  @BuiltValueField(wireName: r'pages')
  int get pages;

  /// The first of those pages.
  @BuiltValueField(wireName: r'true')
  BuiltList<int>? get true_;

  /// The word with what is joined to it (`LR3`, `LR3-40 (M)`), the most frequent first.
  @BuiltValueField(wireName: r'forms')
  BuiltList<KbWordCountFormsInner> get forms;

  /// Forms not listed.
  @BuiltValueField(wireName: r'more')
  int? get more;

  KbWordCount._();

  factory KbWordCount([void updates(KbWordCountBuilder b)]) = _$KbWordCount;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbWordCountBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbWordCount> get serializer => _$KbWordCountSerializer();
}

class _$KbWordCountSerializer implements PrimitiveSerializer<KbWordCount> {
  @override
  final Iterable<Type> types = const [KbWordCount, _$KbWordCount];

  @override
  final String wireName = r'KbWordCount';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbWordCount object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'word';
    yield serializers.serialize(
      object.word,
      specifiedType: const FullType(String),
    );
    yield r'places';
    yield serializers.serialize(
      object.places,
      specifiedType: const FullType(int),
    );
    yield r'pages';
    yield serializers.serialize(
      object.pages,
      specifiedType: const FullType(int),
    );
    if (object.true_ != null) {
      yield r'true';
      yield serializers.serialize(
        object.true_,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
    yield r'forms';
    yield serializers.serialize(
      object.forms,
      specifiedType: const FullType(BuiltList, [FullType(KbWordCountFormsInner)]),
    );
    if (object.more != null) {
      yield r'more';
      yield serializers.serialize(
        object.more,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbWordCount object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbWordCountBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'word':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.word = valueDes;
          break;
        case r'places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.places = valueDes;
          break;
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pages = valueDes;
          break;
        case r'true':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
          if (valueDes == null) continue;
          result.true_.replace(valueDes);
          break;
        case r'forms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbWordCountFormsInner)]),
          ) as BuiltList<KbWordCountFormsInner>;
          result.forms.replace(valueDes);
          break;
        case r'more':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.more = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbWordCount deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbWordCountBuilder();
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


