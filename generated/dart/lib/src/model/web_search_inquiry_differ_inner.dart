//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/web_search_inquiry_differ_inner_values_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'web_search_inquiry_differ_inner.g.dart';

/// WebSearchInquiryDifferInner
///
/// Properties:
/// * [unit] 
/// * [values] 
@BuiltValue()
abstract class WebSearchInquiryDifferInner implements Built<WebSearchInquiryDifferInner, WebSearchInquiryDifferInnerBuilder> {
  @BuiltValueField(wireName: r'unit')
  String? get unit;

  @BuiltValueField(wireName: r'values')
  BuiltList<WebSearchInquiryDifferInnerValuesInner>? get values;

  WebSearchInquiryDifferInner._();

  factory WebSearchInquiryDifferInner([void updates(WebSearchInquiryDifferInnerBuilder b)]) = _$WebSearchInquiryDifferInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebSearchInquiryDifferInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebSearchInquiryDifferInner> get serializer => _$WebSearchInquiryDifferInnerSerializer();
}

class _$WebSearchInquiryDifferInnerSerializer implements PrimitiveSerializer<WebSearchInquiryDifferInner> {
  @override
  final Iterable<Type> types = const [WebSearchInquiryDifferInner, _$WebSearchInquiryDifferInner];

  @override
  final String wireName = r'WebSearchInquiryDifferInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebSearchInquiryDifferInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.unit != null) {
      yield r'unit';
      yield serializers.serialize(
        object.unit,
        specifiedType: const FullType(String),
      );
    }
    if (object.values != null) {
      yield r'values';
      yield serializers.serialize(
        object.values,
        specifiedType: const FullType(BuiltList, [FullType(WebSearchInquiryDifferInnerValuesInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebSearchInquiryDifferInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebSearchInquiryDifferInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'unit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.unit = valueDes;
          break;
        case r'values':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(WebSearchInquiryDifferInnerValuesInner)]),
          ) as BuiltList<WebSearchInquiryDifferInnerValuesInner>?;
          if (valueDes == null) continue;
          result.values.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebSearchInquiryDifferInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebSearchInquiryDifferInnerBuilder();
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


