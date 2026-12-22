//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/retrieval_search_tavily_request_include_raw_content.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'retrieval_search_tavily_request.g.dart';

/// RetrievalSearchTavilyRequest
///
/// Properties:
/// * [query] 
/// * [maxResults] 
/// * [includeRawContent] 
/// * [timeRange] 
/// * [days] 
@BuiltValue()
abstract class RetrievalSearchTavilyRequest implements Built<RetrievalSearchTavilyRequest, RetrievalSearchTavilyRequestBuilder> {
  @BuiltValueField(wireName: r'query')
  String get query;

  @BuiltValueField(wireName: r'max_results')
  int? get maxResults;

  @BuiltValueField(wireName: r'include_raw_content')
  RetrievalSearchTavilyRequestIncludeRawContent? get includeRawContent;

  @BuiltValueField(wireName: r'time_range')
  RetrievalSearchTavilyRequestTimeRangeEnum? get timeRange;
  // enum timeRangeEnum {  day,  week,  month,  year,  };

  @BuiltValueField(wireName: r'days')
  int? get days;

  RetrievalSearchTavilyRequest._();

  factory RetrievalSearchTavilyRequest([void updates(RetrievalSearchTavilyRequestBuilder b)]) = _$RetrievalSearchTavilyRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RetrievalSearchTavilyRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RetrievalSearchTavilyRequest> get serializer => _$RetrievalSearchTavilyRequestSerializer();
}

class _$RetrievalSearchTavilyRequestSerializer implements PrimitiveSerializer<RetrievalSearchTavilyRequest> {
  @override
  final Iterable<Type> types = const [RetrievalSearchTavilyRequest, _$RetrievalSearchTavilyRequest];

  @override
  final String wireName = r'RetrievalSearchTavilyRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RetrievalSearchTavilyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'query';
    yield serializers.serialize(
      object.query,
      specifiedType: const FullType(String),
    );
    if (object.maxResults != null) {
      yield r'max_results';
      yield serializers.serialize(
        object.maxResults,
        specifiedType: const FullType(int),
      );
    }
    if (object.includeRawContent != null) {
      yield r'include_raw_content';
      yield serializers.serialize(
        object.includeRawContent,
        specifiedType: const FullType(RetrievalSearchTavilyRequestIncludeRawContent),
      );
    }
    if (object.timeRange != null) {
      yield r'time_range';
      yield serializers.serialize(
        object.timeRange,
        specifiedType: const FullType(RetrievalSearchTavilyRequestTimeRangeEnum),
      );
    }
    if (object.days != null) {
      yield r'days';
      yield serializers.serialize(
        object.days,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RetrievalSearchTavilyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RetrievalSearchTavilyRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'query':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.query = valueDes;
          break;
        case r'max_results':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.maxResults = valueDes;
          break;
        case r'include_raw_content':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RetrievalSearchTavilyRequestIncludeRawContent),
          ) as RetrievalSearchTavilyRequestIncludeRawContent?;
          if (valueDes == null) continue;
          result.includeRawContent.replace(valueDes);
          break;
        case r'time_range':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RetrievalSearchTavilyRequestTimeRangeEnum),
          ) as RetrievalSearchTavilyRequestTimeRangeEnum?;
          if (valueDes == null) continue;
          result.timeRange = valueDes;
          break;
        case r'days':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.days = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RetrievalSearchTavilyRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RetrievalSearchTavilyRequestBuilder();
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


class RetrievalSearchTavilyRequestTimeRangeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'day')
  static const RetrievalSearchTavilyRequestTimeRangeEnum day = _$retrievalSearchTavilyRequestTimeRangeEnum_day;
  @BuiltValueEnumConst(wireName: r'week')
  static const RetrievalSearchTavilyRequestTimeRangeEnum week = _$retrievalSearchTavilyRequestTimeRangeEnum_week;
  @BuiltValueEnumConst(wireName: r'month')
  static const RetrievalSearchTavilyRequestTimeRangeEnum month = _$retrievalSearchTavilyRequestTimeRangeEnum_month;
  @BuiltValueEnumConst(wireName: r'year')
  static const RetrievalSearchTavilyRequestTimeRangeEnum year = _$retrievalSearchTavilyRequestTimeRangeEnum_year;

  static Serializer<RetrievalSearchTavilyRequestTimeRangeEnum> get serializer => _$retrievalSearchTavilyRequestTimeRangeEnumSerializer;

  const RetrievalSearchTavilyRequestTimeRangeEnum._(String name): super(name);

  static BuiltSet<RetrievalSearchTavilyRequestTimeRangeEnum> get values => _$retrievalSearchTavilyRequestTimeRangeEnumValues;
  static RetrievalSearchTavilyRequestTimeRangeEnum valueOf(String name) => _$retrievalSearchTavilyRequestTimeRangeEnumValueOf(name);
}

