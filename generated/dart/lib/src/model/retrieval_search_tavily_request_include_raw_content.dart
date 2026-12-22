//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'retrieval_search_tavily_request_include_raw_content.g.dart';

/// RetrievalSearchTavilyRequestIncludeRawContent
@BuiltValue()
abstract class RetrievalSearchTavilyRequestIncludeRawContent implements Built<RetrievalSearchTavilyRequestIncludeRawContent, RetrievalSearchTavilyRequestIncludeRawContentBuilder> {
  /// One Of [String], [bool]
  OneOf get oneOf;

  RetrievalSearchTavilyRequestIncludeRawContent._();

  factory RetrievalSearchTavilyRequestIncludeRawContent([void updates(RetrievalSearchTavilyRequestIncludeRawContentBuilder b)]) = _$RetrievalSearchTavilyRequestIncludeRawContent;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RetrievalSearchTavilyRequestIncludeRawContentBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RetrievalSearchTavilyRequestIncludeRawContent> get serializer => _$RetrievalSearchTavilyRequestIncludeRawContentSerializer();
}

class _$RetrievalSearchTavilyRequestIncludeRawContentSerializer implements PrimitiveSerializer<RetrievalSearchTavilyRequestIncludeRawContent> {
  @override
  final Iterable<Type> types = const [RetrievalSearchTavilyRequestIncludeRawContent, _$RetrievalSearchTavilyRequestIncludeRawContent];

  @override
  final String wireName = r'RetrievalSearchTavilyRequestIncludeRawContent';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RetrievalSearchTavilyRequestIncludeRawContent object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    RetrievalSearchTavilyRequestIncludeRawContent object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  RetrievalSearchTavilyRequestIncludeRawContent deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RetrievalSearchTavilyRequestIncludeRawContentBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(bool), FullType(OneOf1Enum), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


