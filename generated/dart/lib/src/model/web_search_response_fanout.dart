//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'web_search_response_fanout.g.dart';

/// Present when several engines were asked at once (since gateway 0.233.0): why (`fresh` · `slow` · `weak` · `always` · `learning` — Auto had not yet compared its leading engine with another, since gateway 0.236.0) and which.
///
/// Properties:
/// * [why] 
/// * [engines] 
@BuiltValue()
abstract class WebSearchResponseFanout implements Built<WebSearchResponseFanout, WebSearchResponseFanoutBuilder> {
  @BuiltValueField(wireName: r'why')
  String? get why;

  @BuiltValueField(wireName: r'engines')
  BuiltList<String>? get engines;

  WebSearchResponseFanout._();

  factory WebSearchResponseFanout([void updates(WebSearchResponseFanoutBuilder b)]) = _$WebSearchResponseFanout;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebSearchResponseFanoutBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebSearchResponseFanout> get serializer => _$WebSearchResponseFanoutSerializer();
}

class _$WebSearchResponseFanoutSerializer implements PrimitiveSerializer<WebSearchResponseFanout> {
  @override
  final Iterable<Type> types = const [WebSearchResponseFanout, _$WebSearchResponseFanout];

  @override
  final String wireName = r'WebSearchResponseFanout';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebSearchResponseFanout object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.why != null) {
      yield r'why';
      yield serializers.serialize(
        object.why,
        specifiedType: const FullType(String),
      );
    }
    if (object.engines != null) {
      yield r'engines';
      yield serializers.serialize(
        object.engines,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebSearchResponseFanout object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebSearchResponseFanoutBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.why = valueDes;
          break;
        case r'engines':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.engines.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebSearchResponseFanout deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebSearchResponseFanoutBuilder();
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


