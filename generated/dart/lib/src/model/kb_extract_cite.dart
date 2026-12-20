//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_cell_cite.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_cite.g.dart';

/// KbExtractCite
///
/// Properties:
/// * [passage] 
/// * [kb] 
/// * [doc] 
/// * [title] 
/// * [page] 
/// * [label] - The number printed on the page.
/// * [section] 
/// * [cite] 
/// * [url] 
/// * [k] 
/// * [past] - From a version that does not hold on the day asked about.
/// * [form] - `picture`: read from a picture by a model.
/// * [table] 
/// * [cover] - On a field's `passages`: the share of the field's own words it carries.
@BuiltValue()
abstract class KbExtractCite implements Built<KbExtractCite, KbExtractCiteBuilder> {
  @BuiltValueField(wireName: r'passage')
  String get passage;

  @BuiltValueField(wireName: r'kb')
  String? get kb;

  @BuiltValueField(wireName: r'doc')
  String get doc;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'page')
  int get page;

  /// The number printed on the page.
  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'section')
  String? get section;

  @BuiltValueField(wireName: r'cite')
  String? get cite;

  @BuiltValueField(wireName: r'url')
  String? get url;

  @BuiltValueField(wireName: r'k')
  String? get k;

  /// From a version that does not hold on the day asked about.
  @BuiltValueField(wireName: r'past')
  bool? get past;

  /// `picture`: read from a picture by a model.
  @BuiltValueField(wireName: r'form')
  String? get form;

  @BuiltValueField(wireName: r'table')
  KbCellCite? get table;

  /// On a field's `passages`: the share of the field's own words it carries.
  @BuiltValueField(wireName: r'cover')
  num? get cover;

  KbExtractCite._();

  factory KbExtractCite([void updates(KbExtractCiteBuilder b)]) = _$KbExtractCite;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractCiteBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractCite> get serializer => _$KbExtractCiteSerializer();
}

class _$KbExtractCiteSerializer implements PrimitiveSerializer<KbExtractCite> {
  @override
  final Iterable<Type> types = const [KbExtractCite, _$KbExtractCite];

  @override
  final String wireName = r'KbExtractCite';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractCite object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'passage';
    yield serializers.serialize(
      object.passage,
      specifiedType: const FullType(String),
    );
    if (object.kb != null) {
      yield r'kb';
      yield serializers.serialize(
        object.kb,
        specifiedType: const FullType(String),
      );
    }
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
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType(String),
      );
    }
    if (object.section != null) {
      yield r'section';
      yield serializers.serialize(
        object.section,
        specifiedType: const FullType(String),
      );
    }
    if (object.cite != null) {
      yield r'cite';
      yield serializers.serialize(
        object.cite,
        specifiedType: const FullType(String),
      );
    }
    if (object.url != null) {
      yield r'url';
      yield serializers.serialize(
        object.url,
        specifiedType: const FullType(String),
      );
    }
    if (object.k != null) {
      yield r'k';
      yield serializers.serialize(
        object.k,
        specifiedType: const FullType(String),
      );
    }
    if (object.past != null) {
      yield r'past';
      yield serializers.serialize(
        object.past,
        specifiedType: const FullType(bool),
      );
    }
    if (object.form != null) {
      yield r'form';
      yield serializers.serialize(
        object.form,
        specifiedType: const FullType(String),
      );
    }
    if (object.table != null) {
      yield r'table';
      yield serializers.serialize(
        object.table,
        specifiedType: const FullType(KbCellCite),
      );
    }
    if (object.cover != null) {
      yield r'cover';
      yield serializers.serialize(
        object.cover,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractCite object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractCiteBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'passage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.passage = valueDes;
          break;
        case r'kb':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.kb = valueDes;
          break;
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
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        case r'section':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.section = valueDes;
          break;
        case r'cite':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cite = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.url = valueDes;
          break;
        case r'k':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.k = valueDes;
          break;
        case r'past':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.past = valueDes;
          break;
        case r'form':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.form = valueDes;
          break;
        case r'table':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbCellCite),
          ) as KbCellCite?;
          if (valueDes == null) continue;
          result.table.replace(valueDes);
          break;
        case r'cover':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.cover = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractCite deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractCiteBuilder();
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


