//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'facet_constraints.g.dart';

/// Who, what was done, about what — matched against the facets stored with each meeting, chat and note (who spoke which line; whether a line decides, takes something on, asks, is left unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern; the record's topics; what a line carries). They re-rank the keyword results (`boost`, the default) or keep only exact matches (`filter`); records the facets alone find join within the same filters. Never the only signal: a question with none is ranked as before. 
///
/// Properties:
/// * [people] - Names as spoken (first or full).
/// * [self] - The person asking (\"what did I promise\").
/// * [says] 
/// * [owes] - The people named owe something (an action item assigned to them).
/// * [topics] 
/// * [contains] 
/// * [kind] 
/// * [terms] - Words the matching line should carry.
/// * [mode] 
@BuiltValue()
abstract class FacetConstraints implements Built<FacetConstraints, FacetConstraintsBuilder> {
  /// Names as spoken (first or full).
  @BuiltValueField(wireName: r'people')
  BuiltList<String>? get people;

  /// The person asking (\"what did I promise\").
  @BuiltValueField(wireName: r'self')
  bool? get self;

  @BuiltValueField(wireName: r'says')
  BuiltList<FacetConstraintsSaysEnum>? get says;
  // enum saysEnum {  decision,  commitment,  action,  question,  unanswered,  disagreement,  agreement,  recommendation,  experience,  concern,  };

  /// The people named owe something (an action item assigned to them).
  @BuiltValueField(wireName: r'owes')
  bool? get owes;

  @BuiltValueField(wireName: r'topics')
  BuiltList<String>? get topics;

  @BuiltValueField(wireName: r'contains')
  BuiltList<FacetConstraintsContainsEnum>? get contains;
  // enum containsEnum {  link,  figure,  date,  code,  };

  @BuiltValueField(wireName: r'kind')
  FacetConstraintsKindEnum? get kind;
  // enum kindEnum {  meeting,  chat,  note,  };

  /// Words the matching line should carry.
  @BuiltValueField(wireName: r'terms')
  BuiltList<String>? get terms;

  @BuiltValueField(wireName: r'mode')
  FacetConstraintsModeEnum? get mode;
  // enum modeEnum {  boost,  filter,  };

  FacetConstraints._();

  factory FacetConstraints([void updates(FacetConstraintsBuilder b)]) = _$FacetConstraints;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FacetConstraintsBuilder b) => b
      ..mode = FacetConstraintsModeEnum.valueOf('boost');

  @BuiltValueSerializer(custom: true)
  static Serializer<FacetConstraints> get serializer => _$FacetConstraintsSerializer();
}

class _$FacetConstraintsSerializer implements PrimitiveSerializer<FacetConstraints> {
  @override
  final Iterable<Type> types = const [FacetConstraints, _$FacetConstraints];

  @override
  final String wireName = r'FacetConstraints';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FacetConstraints object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.people != null) {
      yield r'people';
      yield serializers.serialize(
        object.people,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.self != null) {
      yield r'self';
      yield serializers.serialize(
        object.self,
        specifiedType: const FullType(bool),
      );
    }
    if (object.says != null) {
      yield r'says';
      yield serializers.serialize(
        object.says,
        specifiedType: const FullType(BuiltList, [FullType(FacetConstraintsSaysEnum)]),
      );
    }
    if (object.owes != null) {
      yield r'owes';
      yield serializers.serialize(
        object.owes,
        specifiedType: const FullType(bool),
      );
    }
    if (object.topics != null) {
      yield r'topics';
      yield serializers.serialize(
        object.topics,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.contains != null) {
      yield r'contains';
      yield serializers.serialize(
        object.contains,
        specifiedType: const FullType(BuiltList, [FullType(FacetConstraintsContainsEnum)]),
      );
    }
    if (object.kind != null) {
      yield r'kind';
      yield serializers.serialize(
        object.kind,
        specifiedType: const FullType(FacetConstraintsKindEnum),
      );
    }
    if (object.terms != null) {
      yield r'terms';
      yield serializers.serialize(
        object.terms,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.mode != null) {
      yield r'mode';
      yield serializers.serialize(
        object.mode,
        specifiedType: const FullType(FacetConstraintsModeEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FacetConstraints object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FacetConstraintsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'people':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.people.replace(valueDes);
          break;
        case r'self':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.self = valueDes;
          break;
        case r'says':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(FacetConstraintsSaysEnum)]),
          ) as BuiltList<FacetConstraintsSaysEnum>?;
          if (valueDes == null) continue;
          result.says.replace(valueDes);
          break;
        case r'owes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.owes = valueDes;
          break;
        case r'topics':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.topics.replace(valueDes);
          break;
        case r'contains':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(FacetConstraintsContainsEnum)]),
          ) as BuiltList<FacetConstraintsContainsEnum>?;
          if (valueDes == null) continue;
          result.contains.replace(valueDes);
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(FacetConstraintsKindEnum),
          ) as FacetConstraintsKindEnum?;
          if (valueDes == null) continue;
          result.kind = valueDes;
          break;
        case r'terms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.terms.replace(valueDes);
          break;
        case r'mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(FacetConstraintsModeEnum),
          ) as FacetConstraintsModeEnum?;
          if (valueDes == null) continue;
          result.mode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FacetConstraints deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FacetConstraintsBuilder();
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


class FacetConstraintsSaysEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'decision')
  static const FacetConstraintsSaysEnum decision = _$facetConstraintsSaysEnum_decision;
  @BuiltValueEnumConst(wireName: r'commitment')
  static const FacetConstraintsSaysEnum commitment = _$facetConstraintsSaysEnum_commitment;
  @BuiltValueEnumConst(wireName: r'action')
  static const FacetConstraintsSaysEnum action = _$facetConstraintsSaysEnum_action;
  @BuiltValueEnumConst(wireName: r'question')
  static const FacetConstraintsSaysEnum question = _$facetConstraintsSaysEnum_question;
  @BuiltValueEnumConst(wireName: r'unanswered')
  static const FacetConstraintsSaysEnum unanswered = _$facetConstraintsSaysEnum_unanswered;
  @BuiltValueEnumConst(wireName: r'disagreement')
  static const FacetConstraintsSaysEnum disagreement = _$facetConstraintsSaysEnum_disagreement;
  @BuiltValueEnumConst(wireName: r'agreement')
  static const FacetConstraintsSaysEnum agreement = _$facetConstraintsSaysEnum_agreement;
  @BuiltValueEnumConst(wireName: r'recommendation')
  static const FacetConstraintsSaysEnum recommendation = _$facetConstraintsSaysEnum_recommendation;
  @BuiltValueEnumConst(wireName: r'experience')
  static const FacetConstraintsSaysEnum experience = _$facetConstraintsSaysEnum_experience;
  @BuiltValueEnumConst(wireName: r'concern')
  static const FacetConstraintsSaysEnum concern = _$facetConstraintsSaysEnum_concern;

  static Serializer<FacetConstraintsSaysEnum> get serializer => _$facetConstraintsSaysEnumSerializer;

  const FacetConstraintsSaysEnum._(String name): super(name);

  static BuiltSet<FacetConstraintsSaysEnum> get values => _$facetConstraintsSaysEnumValues;
  static FacetConstraintsSaysEnum valueOf(String name) => _$facetConstraintsSaysEnumValueOf(name);
}

class FacetConstraintsContainsEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'link')
  static const FacetConstraintsContainsEnum link = _$facetConstraintsContainsEnum_link;
  @BuiltValueEnumConst(wireName: r'figure')
  static const FacetConstraintsContainsEnum figure = _$facetConstraintsContainsEnum_figure;
  @BuiltValueEnumConst(wireName: r'date')
  static const FacetConstraintsContainsEnum date = _$facetConstraintsContainsEnum_date;
  @BuiltValueEnumConst(wireName: r'code')
  static const FacetConstraintsContainsEnum code = _$facetConstraintsContainsEnum_code;

  static Serializer<FacetConstraintsContainsEnum> get serializer => _$facetConstraintsContainsEnumSerializer;

  const FacetConstraintsContainsEnum._(String name): super(name);

  static BuiltSet<FacetConstraintsContainsEnum> get values => _$facetConstraintsContainsEnumValues;
  static FacetConstraintsContainsEnum valueOf(String name) => _$facetConstraintsContainsEnumValueOf(name);
}

class FacetConstraintsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'meeting')
  static const FacetConstraintsKindEnum meeting = _$facetConstraintsKindEnum_meeting;
  @BuiltValueEnumConst(wireName: r'chat')
  static const FacetConstraintsKindEnum chat = _$facetConstraintsKindEnum_chat;
  @BuiltValueEnumConst(wireName: r'note')
  static const FacetConstraintsKindEnum note = _$facetConstraintsKindEnum_note;

  static Serializer<FacetConstraintsKindEnum> get serializer => _$facetConstraintsKindEnumSerializer;

  const FacetConstraintsKindEnum._(String name): super(name);

  static BuiltSet<FacetConstraintsKindEnum> get values => _$facetConstraintsKindEnumValues;
  static FacetConstraintsKindEnum valueOf(String name) => _$facetConstraintsKindEnumValueOf(name);
}

class FacetConstraintsModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'boost')
  static const FacetConstraintsModeEnum boost = _$facetConstraintsModeEnum_boost;
  @BuiltValueEnumConst(wireName: r'filter')
  static const FacetConstraintsModeEnum filter = _$facetConstraintsModeEnum_filter;

  static Serializer<FacetConstraintsModeEnum> get serializer => _$facetConstraintsModeEnumSerializer;

  const FacetConstraintsModeEnum._(String name): super(name);

  static BuiltSet<FacetConstraintsModeEnum> get values => _$facetConstraintsModeEnumValues;
  static FacetConstraintsModeEnum valueOf(String name) => _$facetConstraintsModeEnumValueOf(name);
}

