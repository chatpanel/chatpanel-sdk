//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_guide_mark.g.dart';

/// KbGuideMark
///
/// Properties:
/// * [pages] - `161-181`.
/// * [kind] 
/// * [false_] 
@BuiltValue()
abstract class KbGuideMark implements Built<KbGuideMark, KbGuideMarkBuilder> {
  /// `161-181`.
  @BuiltValueField(wireName: r'pages')
  String get pages;

  @BuiltValueField(wireName: r'kind')
  KbGuideMarkKindEnum? get kind;
  // enum kindEnum {  contents,  references,  };

  @BuiltValueField(wireName: r'false')
  bool? get false_;

  KbGuideMark._();

  factory KbGuideMark([void updates(KbGuideMarkBuilder b)]) = _$KbGuideMark;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbGuideMarkBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbGuideMark> get serializer => _$KbGuideMarkSerializer();
}

class _$KbGuideMarkSerializer implements PrimitiveSerializer<KbGuideMark> {
  @override
  final Iterable<Type> types = const [KbGuideMark, _$KbGuideMark];

  @override
  final String wireName = r'KbGuideMark';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbGuideMark object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'pages';
    yield serializers.serialize(
      object.pages,
      specifiedType: const FullType(String),
    );
    if (object.kind != null) {
      yield r'kind';
      yield serializers.serialize(
        object.kind,
        specifiedType: const FullType(KbGuideMarkKindEnum),
      );
    }
    if (object.false_ != null) {
      yield r'false';
      yield serializers.serialize(
        object.false_,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbGuideMark object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbGuideMarkBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.pages = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbGuideMarkKindEnum),
          ) as KbGuideMarkKindEnum?;
          if (valueDes == null) continue;
          result.kind = valueDes;
          break;
        case r'false':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.false_ = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbGuideMark deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbGuideMarkBuilder();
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


class KbGuideMarkKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'contents')
  static const KbGuideMarkKindEnum contents = _$kbGuideMarkKindEnum_contents;
  @BuiltValueEnumConst(wireName: r'references')
  static const KbGuideMarkKindEnum references = _$kbGuideMarkKindEnum_references;

  static Serializer<KbGuideMarkKindEnum> get serializer => _$kbGuideMarkKindEnumSerializer;

  const KbGuideMarkKindEnum._(String name): super(name);

  static BuiltSet<KbGuideMarkKindEnum> get values => _$kbGuideMarkKindEnumValues;
  static KbGuideMarkKindEnum valueOf(String name) => _$kbGuideMarkKindEnumValueOf(name);
}

