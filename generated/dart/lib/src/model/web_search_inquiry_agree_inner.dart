//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'web_search_inquiry_agree_inner.g.dart';

/// WebSearchInquiryAgreeInner
///
/// Properties:
/// * [shown] - The figure as written, with its unit.
/// * [sources] - The ranks of the sources that state it.
@BuiltValue()
abstract class WebSearchInquiryAgreeInner implements Built<WebSearchInquiryAgreeInner, WebSearchInquiryAgreeInnerBuilder> {
  /// The figure as written, with its unit.
  @BuiltValueField(wireName: r'shown')
  String? get shown;

  /// The ranks of the sources that state it.
  @BuiltValueField(wireName: r'sources')
  BuiltList<int>? get sources;

  WebSearchInquiryAgreeInner._();

  factory WebSearchInquiryAgreeInner([void updates(WebSearchInquiryAgreeInnerBuilder b)]) = _$WebSearchInquiryAgreeInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebSearchInquiryAgreeInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebSearchInquiryAgreeInner> get serializer => _$WebSearchInquiryAgreeInnerSerializer();
}

class _$WebSearchInquiryAgreeInnerSerializer implements PrimitiveSerializer<WebSearchInquiryAgreeInner> {
  @override
  final Iterable<Type> types = const [WebSearchInquiryAgreeInner, _$WebSearchInquiryAgreeInner];

  @override
  final String wireName = r'WebSearchInquiryAgreeInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebSearchInquiryAgreeInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.shown != null) {
      yield r'shown';
      yield serializers.serialize(
        object.shown,
        specifiedType: const FullType(String),
      );
    }
    if (object.sources != null) {
      yield r'sources';
      yield serializers.serialize(
        object.sources,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebSearchInquiryAgreeInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebSearchInquiryAgreeInnerBuilder result,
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
        case r'sources':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
          if (valueDes == null) continue;
          result.sources.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebSearchInquiryAgreeInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebSearchInquiryAgreeInnerBuilder();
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


