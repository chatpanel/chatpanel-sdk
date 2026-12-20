//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_guide.g.dart';

/// Pages of a document that say where the rest is.
///
/// Properties:
/// * [kind] 
/// * [title] 
/// * [pages] - `161-181`.
/// * [entries] 
/// * [points] - How many of its entries are in the document.
/// * [by] 
/// * [false_] - Found, and left out by a person.
/// * [sample] 
@BuiltValue()
abstract class KbGuide implements Built<KbGuide, KbGuideBuilder> {
  @BuiltValueField(wireName: r'kind')
  KbGuideKindEnum get kind;
  // enum kindEnum {  contents,  references,  };

  @BuiltValueField(wireName: r'title')
  String get title;

  /// `161-181`.
  @BuiltValueField(wireName: r'pages')
  String get pages;

  @BuiltValueField(wireName: r'entries')
  int get entries;

  /// How many of its entries are in the document.
  @BuiltValueField(wireName: r'points')
  int get points;

  @BuiltValueField(wireName: r'by')
  KbGuideByEnum get by;
  // enum byEnum {  found,  person,  };

  /// Found, and left out by a person.
  @BuiltValueField(wireName: r'false')
  bool? get false_;

  @BuiltValueField(wireName: r'sample')
  BuiltList<String>? get sample;

  KbGuide._();

  factory KbGuide([void updates(KbGuideBuilder b)]) = _$KbGuide;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbGuideBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbGuide> get serializer => _$KbGuideSerializer();
}

class _$KbGuideSerializer implements PrimitiveSerializer<KbGuide> {
  @override
  final Iterable<Type> types = const [KbGuide, _$KbGuide];

  @override
  final String wireName = r'KbGuide';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbGuide object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(KbGuideKindEnum),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'pages';
    yield serializers.serialize(
      object.pages,
      specifiedType: const FullType(String),
    );
    yield r'entries';
    yield serializers.serialize(
      object.entries,
      specifiedType: const FullType(int),
    );
    yield r'points';
    yield serializers.serialize(
      object.points,
      specifiedType: const FullType(int),
    );
    yield r'by';
    yield serializers.serialize(
      object.by,
      specifiedType: const FullType(KbGuideByEnum),
    );
    if (object.false_ != null) {
      yield r'false';
      yield serializers.serialize(
        object.false_,
        specifiedType: const FullType(bool),
      );
    }
    if (object.sample != null) {
      yield r'sample';
      yield serializers.serialize(
        object.sample,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbGuide object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbGuideBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbGuideKindEnum),
          ) as KbGuideKindEnum;
          result.kind = valueDes;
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
            specifiedType: const FullType(String),
          ) as String;
          result.pages = valueDes;
          break;
        case r'entries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.entries = valueDes;
          break;
        case r'points':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.points = valueDes;
          break;
        case r'by':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbGuideByEnum),
          ) as KbGuideByEnum;
          result.by = valueDes;
          break;
        case r'false':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.false_ = valueDes;
          break;
        case r'sample':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.sample.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbGuide deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbGuideBuilder();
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


class KbGuideKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'contents')
  static const KbGuideKindEnum contents = _$kbGuideKindEnum_contents;
  @BuiltValueEnumConst(wireName: r'references')
  static const KbGuideKindEnum references = _$kbGuideKindEnum_references;

  static Serializer<KbGuideKindEnum> get serializer => _$kbGuideKindEnumSerializer;

  const KbGuideKindEnum._(String name): super(name);

  static BuiltSet<KbGuideKindEnum> get values => _$kbGuideKindEnumValues;
  static KbGuideKindEnum valueOf(String name) => _$kbGuideKindEnumValueOf(name);
}

class KbGuideByEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'found')
  static const KbGuideByEnum found = _$kbGuideByEnum_found;
  @BuiltValueEnumConst(wireName: r'person')
  static const KbGuideByEnum person = _$kbGuideByEnum_person;

  static Serializer<KbGuideByEnum> get serializer => _$kbGuideByEnumSerializer;

  const KbGuideByEnum._(String name): super(name);

  static BuiltSet<KbGuideByEnum> get values => _$kbGuideByEnumValues;
  static KbGuideByEnum valueOf(String name) => _$kbGuideByEnumValueOf(name);
}

