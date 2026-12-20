//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_guide_mark.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_mark.g.dart';

/// The documents it is for - `docs`, `urls`, `withTag` - and what is known of them. `null` clears a key.
///
/// Properties:
/// * [docs] 
/// * [urls] - Every version of what is published there.
/// * [withTag] 
/// * [tags] 
/// * [addTags] 
/// * [removeTags] 
/// * [validFrom] 
/// * [validTo] 
/// * [basis] - What the dates rest on.
/// * [proposed] - Published, not adopted: it holds on no day.
/// * [excluded] - Kept, and never read.
/// * [official] - Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused.
/// * [why] - Why it is excluded.
/// * [guides] - Pages that say where the rest is, beyond those found; or one found that is none (`off`). Replaces what was said before.
@BuiltValue()
abstract class KbMark implements Built<KbMark, KbMarkBuilder> {
  @BuiltValueField(wireName: r'docs')
  BuiltList<String>? get docs;

  /// Every version of what is published there.
  @BuiltValueField(wireName: r'urls')
  BuiltList<String>? get urls;

  @BuiltValueField(wireName: r'withTag')
  String? get withTag;

  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  @BuiltValueField(wireName: r'addTags')
  BuiltList<String>? get addTags;

  @BuiltValueField(wireName: r'removeTags')
  BuiltList<String>? get removeTags;

  @BuiltValueField(wireName: r'validFrom')
  Date? get validFrom;

  @BuiltValueField(wireName: r'validTo')
  Date? get validTo;

  /// What the dates rest on.
  @BuiltValueField(wireName: r'basis')
  String? get basis;

  /// Published, not adopted: it holds on no day.
  @BuiltValueField(wireName: r'proposed')
  bool? get proposed;

  /// Kept, and never read.
  @BuiltValueField(wireName: r'excluded')
  bool? get excluded;

  /// Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused.
  @BuiltValueField(wireName: r'official')
  String? get official;

  /// Why it is excluded.
  @BuiltValueField(wireName: r'why')
  String? get why;

  /// Pages that say where the rest is, beyond those found; or one found that is none (`off`). Replaces what was said before.
  @BuiltValueField(wireName: r'guides')
  BuiltList<KbGuideMark>? get guides;

  KbMark._();

  factory KbMark([void updates(KbMarkBuilder b)]) = _$KbMark;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbMarkBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbMark> get serializer => _$KbMarkSerializer();
}

class _$KbMarkSerializer implements PrimitiveSerializer<KbMark> {
  @override
  final Iterable<Type> types = const [KbMark, _$KbMark];

  @override
  final String wireName = r'KbMark';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbMark object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.docs != null) {
      yield r'docs';
      yield serializers.serialize(
        object.docs,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.urls != null) {
      yield r'urls';
      yield serializers.serialize(
        object.urls,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.withTag != null) {
      yield r'withTag';
      yield serializers.serialize(
        object.withTag,
        specifiedType: const FullType(String),
      );
    }
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.addTags != null) {
      yield r'addTags';
      yield serializers.serialize(
        object.addTags,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.removeTags != null) {
      yield r'removeTags';
      yield serializers.serialize(
        object.removeTags,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.validFrom != null) {
      yield r'validFrom';
      yield serializers.serialize(
        object.validFrom,
        specifiedType: const FullType.nullable(Date),
      );
    }
    if (object.validTo != null) {
      yield r'validTo';
      yield serializers.serialize(
        object.validTo,
        specifiedType: const FullType.nullable(Date),
      );
    }
    if (object.basis != null) {
      yield r'basis';
      yield serializers.serialize(
        object.basis,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.proposed != null) {
      yield r'proposed';
      yield serializers.serialize(
        object.proposed,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.excluded != null) {
      yield r'excluded';
      yield serializers.serialize(
        object.excluded,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.official != null) {
      yield r'official';
      yield serializers.serialize(
        object.official,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.why != null) {
      yield r'why';
      yield serializers.serialize(
        object.why,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.guides != null) {
      yield r'guides';
      yield serializers.serialize(
        object.guides,
        specifiedType: const FullType.nullable(BuiltList, [FullType(KbGuideMark)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbMark object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbMarkBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'docs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.docs.replace(valueDes);
          break;
        case r'urls':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.urls.replace(valueDes);
          break;
        case r'withTag':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.withTag = valueDes;
          break;
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.tags.replace(valueDes);
          break;
        case r'addTags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.addTags.replace(valueDes);
          break;
        case r'removeTags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.removeTags.replace(valueDes);
          break;
        case r'validFrom':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.validFrom = valueDes;
          break;
        case r'validTo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.validTo = valueDes;
          break;
        case r'basis':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.basis = valueDes;
          break;
        case r'proposed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.proposed = valueDes;
          break;
        case r'excluded':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.excluded = valueDes;
          break;
        case r'official':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.official = valueDes;
          break;
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.why = valueDes;
          break;
        case r'guides':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbGuideMark)]),
          ) as BuiltList<KbGuideMark>?;
          if (valueDes == null) continue;
          result.guides.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbMark deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbMarkBuilder();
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


