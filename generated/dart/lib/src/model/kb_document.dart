//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_document_pictures.dart';
import 'package:chatpanel/src/model/kb_document_seen_pages_inner.dart';
import 'package:chatpanel/src/model/kb_document_tables.dart';
import 'package:chatpanel/src/model/kb_standing.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/date.dart';
import 'package:chatpanel/src/model/kb_guide.dart';
import 'package:chatpanel/src/model/kb_document_source.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_document.g.dart';

/// KbDocument
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [pages] 
/// * [unread] - Pages past the reader's limit: in the file, not in the index (gateway 0.199.0+).
/// * [only] - The pages that were read, when only some were asked for.
/// * [tables] 
/// * [guides] 
/// * [doubts] - Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight.
/// * [offPicture] - Pages whose words were read off a picture: a scan, or a page whose text layer is not words.
/// * [seenPages] - Of them, those written out by the model the base names.
/// * [pictures] 
/// * [chunks] - Passages.
/// * [type] 
/// * [source_] 
/// * [addedAt] 
/// * [work] - What it is a version of.
/// * [checkedAt] - When the same content was last added again.
/// * [validFrom] 
/// * [validTo] - The first day it no longer holds.
/// * [tags] - The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+).
/// * [proposed] - Published, not adopted: it holds on no day (gateway 0.207.0+).
/// * [basis] - What its dates rest on (gateway 0.207.0+).
/// * [official] - Where it is published.
/// * [excluded] 
/// * [standing] 
/// * [past] - Another version holds now, or it has ended: kept, and left out of a search that does not ask for it.
@BuiltValue()
abstract class KbDocument implements Built<KbDocument, KbDocumentBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'pages')
  int get pages;

  /// Pages past the reader's limit: in the file, not in the index (gateway 0.199.0+).
  @BuiltValueField(wireName: r'unread')
  int? get unread;

  /// The pages that were read, when only some were asked for.
  @BuiltValueField(wireName: r'only')
  String? get only;

  @BuiltValueField(wireName: r'tables')
  KbDocumentTables? get tables;

  @BuiltValueField(wireName: r'guides')
  BuiltList<KbGuide>? get guides;

  /// Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight.
  @BuiltValueField(wireName: r'doubts')
  BuiltList<int>? get doubts;

  /// Pages whose words were read off a picture: a scan, or a page whose text layer is not words.
  @BuiltValueField(wireName: r'offPicture')
  BuiltList<int>? get offPicture;

  /// Of them, those written out by the model the base names.
  @BuiltValueField(wireName: r'seenPages')
  BuiltList<KbDocumentSeenPagesInner>? get seenPages;

  @BuiltValueField(wireName: r'pictures')
  KbDocumentPictures? get pictures;

  /// Passages.
  @BuiltValueField(wireName: r'chunks')
  int get chunks;

  @BuiltValueField(wireName: r'type')
  String? get type;

  @BuiltValueField(wireName: r'source')
  KbDocumentSource? get source_;

  @BuiltValueField(wireName: r'addedAt')
  int? get addedAt;

  /// What it is a version of.
  @BuiltValueField(wireName: r'work')
  String? get work;

  /// When the same content was last added again.
  @BuiltValueField(wireName: r'checkedAt')
  int? get checkedAt;

  @BuiltValueField(wireName: r'validFrom')
  Date? get validFrom;

  /// The first day it no longer holds.
  @BuiltValueField(wireName: r'validTo')
  Date? get validTo;

  /// The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+).
  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  /// Published, not adopted: it holds on no day (gateway 0.207.0+).
  @BuiltValueField(wireName: r'proposed')
  bool? get proposed;

  /// What its dates rest on (gateway 0.207.0+).
  @BuiltValueField(wireName: r'basis')
  String? get basis;

  /// Where it is published.
  @BuiltValueField(wireName: r'official')
  String? get official;

  @BuiltValueField(wireName: r'excluded')
  bool? get excluded;

  @BuiltValueField(wireName: r'standing')
  KbStanding? get standing;

  /// Another version holds now, or it has ended: kept, and left out of a search that does not ask for it.
  @BuiltValueField(wireName: r'past')
  bool? get past;

  KbDocument._();

  factory KbDocument([void updates(KbDocumentBuilder b)]) = _$KbDocument;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbDocumentBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbDocument> get serializer => _$KbDocumentSerializer();
}

class _$KbDocumentSerializer implements PrimitiveSerializer<KbDocument> {
  @override
  final Iterable<Type> types = const [KbDocument, _$KbDocument];

  @override
  final String wireName = r'KbDocument';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbDocument object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'pages';
    yield serializers.serialize(
      object.pages,
      specifiedType: const FullType(int),
    );
    if (object.unread != null) {
      yield r'unread';
      yield serializers.serialize(
        object.unread,
        specifiedType: const FullType(int),
      );
    }
    if (object.only != null) {
      yield r'only';
      yield serializers.serialize(
        object.only,
        specifiedType: const FullType(String),
      );
    }
    if (object.tables != null) {
      yield r'tables';
      yield serializers.serialize(
        object.tables,
        specifiedType: const FullType(KbDocumentTables),
      );
    }
    if (object.guides != null) {
      yield r'guides';
      yield serializers.serialize(
        object.guides,
        specifiedType: const FullType(BuiltList, [FullType(KbGuide)]),
      );
    }
    if (object.doubts != null) {
      yield r'doubts';
      yield serializers.serialize(
        object.doubts,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
    if (object.offPicture != null) {
      yield r'offPicture';
      yield serializers.serialize(
        object.offPicture,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
    if (object.seenPages != null) {
      yield r'seenPages';
      yield serializers.serialize(
        object.seenPages,
        specifiedType: const FullType(BuiltList, [FullType(KbDocumentSeenPagesInner)]),
      );
    }
    if (object.pictures != null) {
      yield r'pictures';
      yield serializers.serialize(
        object.pictures,
        specifiedType: const FullType(KbDocumentPictures),
      );
    }
    yield r'chunks';
    yield serializers.serialize(
      object.chunks,
      specifiedType: const FullType(int),
    );
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(String),
      );
    }
    if (object.source_ != null) {
      yield r'source';
      yield serializers.serialize(
        object.source_,
        specifiedType: const FullType(KbDocumentSource),
      );
    }
    if (object.addedAt != null) {
      yield r'addedAt';
      yield serializers.serialize(
        object.addedAt,
        specifiedType: const FullType(int),
      );
    }
    if (object.work != null) {
      yield r'work';
      yield serializers.serialize(
        object.work,
        specifiedType: const FullType(String),
      );
    }
    if (object.checkedAt != null) {
      yield r'checkedAt';
      yield serializers.serialize(
        object.checkedAt,
        specifiedType: const FullType(int),
      );
    }
    if (object.validFrom != null) {
      yield r'validFrom';
      yield serializers.serialize(
        object.validFrom,
        specifiedType: const FullType(Date),
      );
    }
    if (object.validTo != null) {
      yield r'validTo';
      yield serializers.serialize(
        object.validTo,
        specifiedType: const FullType(Date),
      );
    }
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.proposed != null) {
      yield r'proposed';
      yield serializers.serialize(
        object.proposed,
        specifiedType: const FullType(bool),
      );
    }
    if (object.basis != null) {
      yield r'basis';
      yield serializers.serialize(
        object.basis,
        specifiedType: const FullType(String),
      );
    }
    if (object.official != null) {
      yield r'official';
      yield serializers.serialize(
        object.official,
        specifiedType: const FullType(String),
      );
    }
    if (object.excluded != null) {
      yield r'excluded';
      yield serializers.serialize(
        object.excluded,
        specifiedType: const FullType(bool),
      );
    }
    if (object.standing != null) {
      yield r'standing';
      yield serializers.serialize(
        object.standing,
        specifiedType: const FullType(KbStanding),
      );
    }
    if (object.past != null) {
      yield r'past';
      yield serializers.serialize(
        object.past,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbDocument object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbDocumentBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pages = valueDes;
          break;
        case r'unread':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.unread = valueDes;
          break;
        case r'only':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.only = valueDes;
          break;
        case r'tables':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbDocumentTables),
          ) as KbDocumentTables?;
          if (valueDes == null) continue;
          result.tables.replace(valueDes);
          break;
        case r'guides':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbGuide)]),
          ) as BuiltList<KbGuide>?;
          if (valueDes == null) continue;
          result.guides.replace(valueDes);
          break;
        case r'doubts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
          if (valueDes == null) continue;
          result.doubts.replace(valueDes);
          break;
        case r'offPicture':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
          if (valueDes == null) continue;
          result.offPicture.replace(valueDes);
          break;
        case r'seenPages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbDocumentSeenPagesInner)]),
          ) as BuiltList<KbDocumentSeenPagesInner>?;
          if (valueDes == null) continue;
          result.seenPages.replace(valueDes);
          break;
        case r'pictures':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbDocumentPictures),
          ) as KbDocumentPictures?;
          if (valueDes == null) continue;
          result.pictures.replace(valueDes);
          break;
        case r'chunks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.chunks = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbDocumentSource),
          ) as KbDocumentSource?;
          if (valueDes == null) continue;
          result.source_.replace(valueDes);
          break;
        case r'addedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.addedAt = valueDes;
          break;
        case r'work':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.work = valueDes;
          break;
        case r'checkedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.checkedAt = valueDes;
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
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.tags.replace(valueDes);
          break;
        case r'proposed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.proposed = valueDes;
          break;
        case r'basis':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.basis = valueDes;
          break;
        case r'official':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.official = valueDes;
          break;
        case r'excluded':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.excluded = valueDes;
          break;
        case r'standing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbStanding),
          ) as KbStanding?;
          if (valueDes == null) continue;
          result.standing.replace(valueDes);
          break;
        case r'past':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.past = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbDocument deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbDocumentBuilder();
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


