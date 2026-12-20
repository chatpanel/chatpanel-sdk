//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_extract_case.dart';
import 'package:built_collection/built_collection.dart';
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'kb_extract_request_cases_inner.g.dart';

/// KbExtractRequestCasesInner
///
/// Properties:
/// * [id] 
/// * [names] - Other ways the documents write it, besides the id.
/// * [places] - The parts of the documents that set it out: a chapter's or a section's number (`23.45`), or the words of a heading. It is looked for there, with the other cases of the same place, and a figure for it printed elsewhere does not end the search.
@BuiltValue()
abstract class KbExtractRequestCasesInner implements Built<KbExtractRequestCasesInner, KbExtractRequestCasesInnerBuilder> {
  /// One Of [KbExtractCase], [String]
  OneOf get oneOf;

  KbExtractRequestCasesInner._();

  factory KbExtractRequestCasesInner([void updates(KbExtractRequestCasesInnerBuilder b)]) = _$KbExtractRequestCasesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractRequestCasesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractRequestCasesInner> get serializer => _$KbExtractRequestCasesInnerSerializer();
}

class _$KbExtractRequestCasesInnerSerializer implements PrimitiveSerializer<KbExtractRequestCasesInner> {
  @override
  final Iterable<Type> types = const [KbExtractRequestCasesInner, _$KbExtractRequestCasesInner];

  @override
  final String wireName = r'KbExtractRequestCasesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractRequestCasesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractRequestCasesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  KbExtractRequestCasesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractRequestCasesInnerBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(String), FullType(KbExtractCase), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


