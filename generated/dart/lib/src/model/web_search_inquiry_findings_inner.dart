//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'web_search_inquiry_findings_inner.g.dart';

/// WebSearchInquiryFindingsInner
///
/// Properties:
/// * [code] 
/// * [count] 
@BuiltValue()
abstract class WebSearchInquiryFindingsInner implements Built<WebSearchInquiryFindingsInner, WebSearchInquiryFindingsInnerBuilder> {
  @BuiltValueField(wireName: r'code')
  String? get code;

  @BuiltValueField(wireName: r'count')
  int? get count;

  WebSearchInquiryFindingsInner._();

  factory WebSearchInquiryFindingsInner([void updates(WebSearchInquiryFindingsInnerBuilder b)]) = _$WebSearchInquiryFindingsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebSearchInquiryFindingsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebSearchInquiryFindingsInner> get serializer => _$WebSearchInquiryFindingsInnerSerializer();
}

class _$WebSearchInquiryFindingsInnerSerializer implements PrimitiveSerializer<WebSearchInquiryFindingsInner> {
  @override
  final Iterable<Type> types = const [WebSearchInquiryFindingsInner, _$WebSearchInquiryFindingsInner];

  @override
  final String wireName = r'WebSearchInquiryFindingsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebSearchInquiryFindingsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.code != null) {
      yield r'code';
      yield serializers.serialize(
        object.code,
        specifiedType: const FullType(String),
      );
    }
    if (object.count != null) {
      yield r'count';
      yield serializers.serialize(
        object.count,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebSearchInquiryFindingsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebSearchInquiryFindingsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.code = valueDes;
          break;
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.count = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebSearchInquiryFindingsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebSearchInquiryFindingsInnerBuilder();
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


