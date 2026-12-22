//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/facet_constraints.dart';
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'research_request_facets.g.dart';

/// Constraints of your own for finding and listing (who, which act, which topic), or `false` to leave them out. Omitted: the question is read for them.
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
abstract class ResearchRequestFacets implements Built<ResearchRequestFacets, ResearchRequestFacetsBuilder> {
  /// One Of [FacetConstraints], [bool]
  OneOf get oneOf;

  ResearchRequestFacets._();

  factory ResearchRequestFacets([void updates(ResearchRequestFacetsBuilder b)]) = _$ResearchRequestFacets;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResearchRequestFacetsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResearchRequestFacets> get serializer => _$ResearchRequestFacetsSerializer();
}

class _$ResearchRequestFacetsSerializer implements PrimitiveSerializer<ResearchRequestFacets> {
  @override
  final Iterable<Type> types = const [ResearchRequestFacets, _$ResearchRequestFacets];

  @override
  final String wireName = r'ResearchRequestFacets';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResearchRequestFacets object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    ResearchRequestFacets object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  ResearchRequestFacets deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResearchRequestFacetsBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(FacetConstraints), FullType(bool), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


class ResearchRequestFacetsSaysEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'decision')
  static const ResearchRequestFacetsSaysEnum decision = _$researchRequestFacetsSaysEnum_decision;
  @BuiltValueEnumConst(wireName: r'commitment')
  static const ResearchRequestFacetsSaysEnum commitment = _$researchRequestFacetsSaysEnum_commitment;
  @BuiltValueEnumConst(wireName: r'action')
  static const ResearchRequestFacetsSaysEnum action = _$researchRequestFacetsSaysEnum_action;
  @BuiltValueEnumConst(wireName: r'question')
  static const ResearchRequestFacetsSaysEnum question = _$researchRequestFacetsSaysEnum_question;
  @BuiltValueEnumConst(wireName: r'unanswered')
  static const ResearchRequestFacetsSaysEnum unanswered = _$researchRequestFacetsSaysEnum_unanswered;
  @BuiltValueEnumConst(wireName: r'disagreement')
  static const ResearchRequestFacetsSaysEnum disagreement = _$researchRequestFacetsSaysEnum_disagreement;
  @BuiltValueEnumConst(wireName: r'agreement')
  static const ResearchRequestFacetsSaysEnum agreement = _$researchRequestFacetsSaysEnum_agreement;
  @BuiltValueEnumConst(wireName: r'recommendation')
  static const ResearchRequestFacetsSaysEnum recommendation = _$researchRequestFacetsSaysEnum_recommendation;
  @BuiltValueEnumConst(wireName: r'experience')
  static const ResearchRequestFacetsSaysEnum experience = _$researchRequestFacetsSaysEnum_experience;
  @BuiltValueEnumConst(wireName: r'concern')
  static const ResearchRequestFacetsSaysEnum concern = _$researchRequestFacetsSaysEnum_concern;

  static Serializer<ResearchRequestFacetsSaysEnum> get serializer => _$researchRequestFacetsSaysEnumSerializer;

  const ResearchRequestFacetsSaysEnum._(String name): super(name);

  static BuiltSet<ResearchRequestFacetsSaysEnum> get values => _$researchRequestFacetsSaysEnumValues;
  static ResearchRequestFacetsSaysEnum valueOf(String name) => _$researchRequestFacetsSaysEnumValueOf(name);
}

class ResearchRequestFacetsContainsEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'link')
  static const ResearchRequestFacetsContainsEnum link = _$researchRequestFacetsContainsEnum_link;
  @BuiltValueEnumConst(wireName: r'figure')
  static const ResearchRequestFacetsContainsEnum figure = _$researchRequestFacetsContainsEnum_figure;
  @BuiltValueEnumConst(wireName: r'date')
  static const ResearchRequestFacetsContainsEnum date = _$researchRequestFacetsContainsEnum_date;
  @BuiltValueEnumConst(wireName: r'code')
  static const ResearchRequestFacetsContainsEnum code = _$researchRequestFacetsContainsEnum_code;

  static Serializer<ResearchRequestFacetsContainsEnum> get serializer => _$researchRequestFacetsContainsEnumSerializer;

  const ResearchRequestFacetsContainsEnum._(String name): super(name);

  static BuiltSet<ResearchRequestFacetsContainsEnum> get values => _$researchRequestFacetsContainsEnumValues;
  static ResearchRequestFacetsContainsEnum valueOf(String name) => _$researchRequestFacetsContainsEnumValueOf(name);
}

class ResearchRequestFacetsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'meeting')
  static const ResearchRequestFacetsKindEnum meeting = _$researchRequestFacetsKindEnum_meeting;
  @BuiltValueEnumConst(wireName: r'chat')
  static const ResearchRequestFacetsKindEnum chat = _$researchRequestFacetsKindEnum_chat;
  @BuiltValueEnumConst(wireName: r'note')
  static const ResearchRequestFacetsKindEnum note = _$researchRequestFacetsKindEnum_note;

  static Serializer<ResearchRequestFacetsKindEnum> get serializer => _$researchRequestFacetsKindEnumSerializer;

  const ResearchRequestFacetsKindEnum._(String name): super(name);

  static BuiltSet<ResearchRequestFacetsKindEnum> get values => _$researchRequestFacetsKindEnumValues;
  static ResearchRequestFacetsKindEnum valueOf(String name) => _$researchRequestFacetsKindEnumValueOf(name);
}

class ResearchRequestFacetsModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'boost')
  static const ResearchRequestFacetsModeEnum boost = _$researchRequestFacetsModeEnum_boost;
  @BuiltValueEnumConst(wireName: r'filter')
  static const ResearchRequestFacetsModeEnum filter = _$researchRequestFacetsModeEnum_filter;

  static Serializer<ResearchRequestFacetsModeEnum> get serializer => _$researchRequestFacetsModeEnumSerializer;

  const ResearchRequestFacetsModeEnum._(String name): super(name);

  static BuiltSet<ResearchRequestFacetsModeEnum> get values => _$researchRequestFacetsModeEnumValues;
  static ResearchRequestFacetsModeEnum valueOf(String name) => _$researchRequestFacetsModeEnumValueOf(name);
}

