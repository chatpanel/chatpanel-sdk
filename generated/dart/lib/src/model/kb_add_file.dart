//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_add_file.g.dart';

/// KbAddFile
///
/// Properties:
/// * [path] 
/// * [title] 
/// * [url] - The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+).
/// * [pages] - Read only these pages of it — `1-386`, `2, 10-14`; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+).
/// * [work] - What it is a version of, when its address does not say: editions published at addresses of their own.
/// * [validFrom] - The day it took effect. Without one, the day it was first added stands in.
/// * [validTo] - The first day it no longer holds.
/// * [tags] - The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+).
/// * [proposed] - Published, not adopted: it holds on no day (gateway 0.207.0+).
/// * [basis] - What its dates rest on (gateway 0.207.0+).
@BuiltValue()
abstract class KbAddFile implements Built<KbAddFile, KbAddFileBuilder> {
  @BuiltValueField(wireName: r'path')
  String get path;

  @BuiltValueField(wireName: r'title')
  String? get title;

  /// The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+).
  @BuiltValueField(wireName: r'url')
  String? get url;

  /// Read only these pages of it — `1-386`, `2, 10-14`; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+).
  @BuiltValueField(wireName: r'pages')
  String? get pages;

  /// What it is a version of, when its address does not say: editions published at addresses of their own.
  @BuiltValueField(wireName: r'work')
  String? get work;

  /// The day it took effect. Without one, the day it was first added stands in.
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

  KbAddFile._();

  factory KbAddFile([void updates(KbAddFileBuilder b)]) = _$KbAddFile;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbAddFileBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbAddFile> get serializer => _$KbAddFileSerializer();
}

class _$KbAddFileSerializer implements PrimitiveSerializer<KbAddFile> {
  @override
  final Iterable<Type> types = const [KbAddFile, _$KbAddFile];

  @override
  final String wireName = r'KbAddFile';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbAddFile object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'path';
    yield serializers.serialize(
      object.path,
      specifiedType: const FullType(String),
    );
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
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
    if (object.pages != null) {
      yield r'pages';
      yield serializers.serialize(
        object.pages,
        specifiedType: const FullType(String),
      );
    }
    if (object.work != null) {
      yield r'work';
      yield serializers.serialize(
        object.work,
        specifiedType: const FullType(String),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    KbAddFile object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbAddFileBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.path = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.url = valueDes;
          break;
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pages = valueDes;
          break;
        case r'work':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.work = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbAddFile deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbAddFileBuilder();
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


