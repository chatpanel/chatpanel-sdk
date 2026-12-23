//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'web_search_inquiry_differ_inner_values_inner.g.dart';

/// WebSearchInquiryDifferInnerValuesInner
///
/// Properties:
/// * [shown] 
/// * [rank] - The source's rank.
@BuiltValue()
abstract class WebSearchInquiryDifferInnerValuesInner implements Built<WebSearchInquiryDifferInnerValuesInner, WebSearchInquiryDifferInnerValuesInnerBuilder> {
  @BuiltValueField(wireName: r'shown')
  String? get shown;

  /// The source's rank.
  @BuiltValueField(wireName: r'rank')
  int? get rank;

  WebSearchInquiryDifferInnerValuesInner._();

  factory WebSearchInquiryDifferInnerValuesInner([void updates(WebSearchInquiryDifferInnerValuesInnerBuilder b)]) = _$WebSearchInquiryDifferInnerValuesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebSearchInquiryDifferInnerValuesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebSearchInquiryDifferInnerValuesInner> get serializer => _$WebSearchInquiryDifferInnerValuesInnerSerializer();
}

class _$WebSearchInquiryDifferInnerValuesInnerSerializer implements PrimitiveSerializer<WebSearchInquiryDifferInnerValuesInner> {
  @override
  final Iterable<Type> types = const [WebSearchInquiryDifferInnerValuesInner, _$WebSearchInquiryDifferInnerValuesInner];

  @override
  final String wireName = r'WebSearchInquiryDifferInnerValuesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebSearchInquiryDifferInnerValuesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.shown != null) {
      yield r'shown';
      yield serializers.serialize(
        object.shown,
        specifiedType: const FullType(String),
      );
    }
    if (object.rank != null) {
      yield r'rank';
      yield serializers.serialize(
        object.rank,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebSearchInquiryDifferInnerValuesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebSearchInquiryDifferInnerValuesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'shown':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shown = valueDes;
          break;
        case r'rank':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rank = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebSearchInquiryDifferInnerValuesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebSearchInquiryDifferInnerValuesInnerBuilder();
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


