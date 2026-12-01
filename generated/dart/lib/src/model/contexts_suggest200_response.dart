//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/contexts_suggest200_response_suggestions_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contexts_suggest200_response.g.dart';

/// ContextsSuggest200Response
///
/// Properties:
/// * [ok] 
/// * [suggestions] 
@BuiltValue()
abstract class ContextsSuggest200Response implements Built<ContextsSuggest200Response, ContextsSuggest200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'suggestions')
  BuiltList<ContextsSuggest200ResponseSuggestionsInner> get suggestions;

  ContextsSuggest200Response._();

  factory ContextsSuggest200Response([void updates(ContextsSuggest200ResponseBuilder b)]) = _$ContextsSuggest200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsSuggest200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsSuggest200Response> get serializer => _$ContextsSuggest200ResponseSerializer();
}

class _$ContextsSuggest200ResponseSerializer implements PrimitiveSerializer<ContextsSuggest200Response> {
  @override
  final Iterable<Type> types = const [ContextsSuggest200Response, _$ContextsSuggest200Response];

  @override
  final String wireName = r'ContextsSuggest200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsSuggest200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'suggestions';
    yield serializers.serialize(
      object.suggestions,
      specifiedType: const FullType(BuiltList, [FullType(ContextsSuggest200ResponseSuggestionsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsSuggest200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextsSuggest200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        case r'suggestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ContextsSuggest200ResponseSuggestionsInner)]),
          ) as BuiltList<ContextsSuggest200ResponseSuggestionsInner>;
          result.suggestions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextsSuggest200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsSuggest200ResponseBuilder();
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


