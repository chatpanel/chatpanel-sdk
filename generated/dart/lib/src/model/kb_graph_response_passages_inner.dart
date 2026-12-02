//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_graph_response_passages_inner.g.dart';

/// KbGraphResponsePassagesInner
///
/// Properties:
/// * [id] 
/// * [why] 
/// * [title] 
/// * [page] 
/// * [label] - The printed page label.
/// * [section] 
/// * [cite] 
/// * [text] - The passage's first characters; read the whole one by id.
/// * [relevance] - How much of the question it answers (with `query`).
@BuiltValue()
abstract class KbGraphResponsePassagesInner implements Built<KbGraphResponsePassagesInner, KbGraphResponsePassagesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'why')
  String? get why;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'page')
  int? get page;

  /// The printed page label.
  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'section')
  String? get section;

  @BuiltValueField(wireName: r'cite')
  String? get cite;

  /// The passage's first characters; read the whole one by id.
  @BuiltValueField(wireName: r'text')
  String? get text;

  /// How much of the question it answers (with `query`).
  @BuiltValueField(wireName: r'relevance')
  num? get relevance;

  KbGraphResponsePassagesInner._();

  factory KbGraphResponsePassagesInner([void updates(KbGraphResponsePassagesInnerBuilder b)]) = _$KbGraphResponsePassagesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbGraphResponsePassagesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbGraphResponsePassagesInner> get serializer => _$KbGraphResponsePassagesInnerSerializer();
}

class _$KbGraphResponsePassagesInnerSerializer implements PrimitiveSerializer<KbGraphResponsePassagesInner> {
  @override
  final Iterable<Type> types = const [KbGraphResponsePassagesInner, _$KbGraphResponsePassagesInner];

  @override
  final String wireName = r'KbGraphResponsePassagesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbGraphResponsePassagesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.why != null) {
      yield r'why';
      yield serializers.serialize(
        object.why,
        specifiedType: const FullType(String),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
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
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
    if (object.relevance != null) {
      yield r'relevance';
      yield serializers.serialize(
        object.relevance,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbGraphResponsePassagesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbGraphResponsePassagesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.why = valueDes;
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
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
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
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        case r'relevance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.relevance = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbGraphResponsePassagesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbGraphResponsePassagesInnerBuilder();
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


