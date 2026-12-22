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

part 'smart_search_request_all_of_facets.g.dart';

/// Constraints of your own (they win over what the question states), or `false` to rank by the words alone. Omitted: the question is read for a person, an act, a topic and a kind.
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
abstract class SmartSearchRequestAllOfFacets implements Built<SmartSearchRequestAllOfFacets, SmartSearchRequestAllOfFacetsBuilder> {
  /// One Of [FacetConstraints], [bool]
  OneOf get oneOf;

  SmartSearchRequestAllOfFacets._();

  factory SmartSearchRequestAllOfFacets([void updates(SmartSearchRequestAllOfFacetsBuilder b)]) = _$SmartSearchRequestAllOfFacets;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SmartSearchRequestAllOfFacetsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SmartSearchRequestAllOfFacets> get serializer => _$SmartSearchRequestAllOfFacetsSerializer();
}

class _$SmartSearchRequestAllOfFacetsSerializer implements PrimitiveSerializer<SmartSearchRequestAllOfFacets> {
  @override
  final Iterable<Type> types = const [SmartSearchRequestAllOfFacets, _$SmartSearchRequestAllOfFacets];

  @override
  final String wireName = r'SmartSearchRequestAllOfFacets';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SmartSearchRequestAllOfFacets object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    SmartSearchRequestAllOfFacets object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  SmartSearchRequestAllOfFacets deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SmartSearchRequestAllOfFacetsBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(FacetConstraints), FullType(bool), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


class SmartSearchRequestAllOfFacetsSaysEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'decision')
  static const SmartSearchRequestAllOfFacetsSaysEnum decision = _$smartSearchRequestAllOfFacetsSaysEnum_decision;
  @BuiltValueEnumConst(wireName: r'commitment')
  static const SmartSearchRequestAllOfFacetsSaysEnum commitment = _$smartSearchRequestAllOfFacetsSaysEnum_commitment;
  @BuiltValueEnumConst(wireName: r'action')
  static const SmartSearchRequestAllOfFacetsSaysEnum action = _$smartSearchRequestAllOfFacetsSaysEnum_action;
  @BuiltValueEnumConst(wireName: r'question')
  static const SmartSearchRequestAllOfFacetsSaysEnum question = _$smartSearchRequestAllOfFacetsSaysEnum_question;
  @BuiltValueEnumConst(wireName: r'unanswered')
  static const SmartSearchRequestAllOfFacetsSaysEnum unanswered = _$smartSearchRequestAllOfFacetsSaysEnum_unanswered;
  @BuiltValueEnumConst(wireName: r'disagreement')
  static const SmartSearchRequestAllOfFacetsSaysEnum disagreement = _$smartSearchRequestAllOfFacetsSaysEnum_disagreement;
  @BuiltValueEnumConst(wireName: r'agreement')
  static const SmartSearchRequestAllOfFacetsSaysEnum agreement = _$smartSearchRequestAllOfFacetsSaysEnum_agreement;
  @BuiltValueEnumConst(wireName: r'recommendation')
  static const SmartSearchRequestAllOfFacetsSaysEnum recommendation = _$smartSearchRequestAllOfFacetsSaysEnum_recommendation;
  @BuiltValueEnumConst(wireName: r'experience')
  static const SmartSearchRequestAllOfFacetsSaysEnum experience = _$smartSearchRequestAllOfFacetsSaysEnum_experience;
  @BuiltValueEnumConst(wireName: r'concern')
  static const SmartSearchRequestAllOfFacetsSaysEnum concern = _$smartSearchRequestAllOfFacetsSaysEnum_concern;

  static Serializer<SmartSearchRequestAllOfFacetsSaysEnum> get serializer => _$smartSearchRequestAllOfFacetsSaysEnumSerializer;

  const SmartSearchRequestAllOfFacetsSaysEnum._(String name): super(name);

  static BuiltSet<SmartSearchRequestAllOfFacetsSaysEnum> get values => _$smartSearchRequestAllOfFacetsSaysEnumValues;
  static SmartSearchRequestAllOfFacetsSaysEnum valueOf(String name) => _$smartSearchRequestAllOfFacetsSaysEnumValueOf(name);
}

class SmartSearchRequestAllOfFacetsContainsEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'link')
  static const SmartSearchRequestAllOfFacetsContainsEnum link = _$smartSearchRequestAllOfFacetsContainsEnum_link;
  @BuiltValueEnumConst(wireName: r'figure')
  static const SmartSearchRequestAllOfFacetsContainsEnum figure = _$smartSearchRequestAllOfFacetsContainsEnum_figure;
  @BuiltValueEnumConst(wireName: r'date')
  static const SmartSearchRequestAllOfFacetsContainsEnum date = _$smartSearchRequestAllOfFacetsContainsEnum_date;
  @BuiltValueEnumConst(wireName: r'code')
  static const SmartSearchRequestAllOfFacetsContainsEnum code = _$smartSearchRequestAllOfFacetsContainsEnum_code;

  static Serializer<SmartSearchRequestAllOfFacetsContainsEnum> get serializer => _$smartSearchRequestAllOfFacetsContainsEnumSerializer;

  const SmartSearchRequestAllOfFacetsContainsEnum._(String name): super(name);

  static BuiltSet<SmartSearchRequestAllOfFacetsContainsEnum> get values => _$smartSearchRequestAllOfFacetsContainsEnumValues;
  static SmartSearchRequestAllOfFacetsContainsEnum valueOf(String name) => _$smartSearchRequestAllOfFacetsContainsEnumValueOf(name);
}

class SmartSearchRequestAllOfFacetsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'meeting')
  static const SmartSearchRequestAllOfFacetsKindEnum meeting = _$smartSearchRequestAllOfFacetsKindEnum_meeting;
  @BuiltValueEnumConst(wireName: r'chat')
  static const SmartSearchRequestAllOfFacetsKindEnum chat = _$smartSearchRequestAllOfFacetsKindEnum_chat;
  @BuiltValueEnumConst(wireName: r'note')
  static const SmartSearchRequestAllOfFacetsKindEnum note = _$smartSearchRequestAllOfFacetsKindEnum_note;

  static Serializer<SmartSearchRequestAllOfFacetsKindEnum> get serializer => _$smartSearchRequestAllOfFacetsKindEnumSerializer;

  const SmartSearchRequestAllOfFacetsKindEnum._(String name): super(name);

  static BuiltSet<SmartSearchRequestAllOfFacetsKindEnum> get values => _$smartSearchRequestAllOfFacetsKindEnumValues;
  static SmartSearchRequestAllOfFacetsKindEnum valueOf(String name) => _$smartSearchRequestAllOfFacetsKindEnumValueOf(name);
}

class SmartSearchRequestAllOfFacetsModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'boost')
  static const SmartSearchRequestAllOfFacetsModeEnum boost = _$smartSearchRequestAllOfFacetsModeEnum_boost;
  @BuiltValueEnumConst(wireName: r'filter')
  static const SmartSearchRequestAllOfFacetsModeEnum filter = _$smartSearchRequestAllOfFacetsModeEnum_filter;

  static Serializer<SmartSearchRequestAllOfFacetsModeEnum> get serializer => _$smartSearchRequestAllOfFacetsModeEnumSerializer;

  const SmartSearchRequestAllOfFacetsModeEnum._(String name): super(name);

  static BuiltSet<SmartSearchRequestAllOfFacetsModeEnum> get values => _$smartSearchRequestAllOfFacetsModeEnumValues;
  static SmartSearchRequestAllOfFacetsModeEnum valueOf(String name) => _$smartSearchRequestAllOfFacetsModeEnumValueOf(name);
}

