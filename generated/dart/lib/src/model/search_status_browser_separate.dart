//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'search_status_browser_separate.g.dart';

/// SearchStatusBrowserSeparate
///
/// Properties:
/// * [available] 
@BuiltValue()
abstract class SearchStatusBrowserSeparate implements Built<SearchStatusBrowserSeparate, SearchStatusBrowserSeparateBuilder> {
  @BuiltValueField(wireName: r'available')
  bool? get available;

  SearchStatusBrowserSeparate._();

  factory SearchStatusBrowserSeparate([void updates(SearchStatusBrowserSeparateBuilder b)]) = _$SearchStatusBrowserSeparate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SearchStatusBrowserSeparateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SearchStatusBrowserSeparate> get serializer => _$SearchStatusBrowserSeparateSerializer();
}

class _$SearchStatusBrowserSeparateSerializer implements PrimitiveSerializer<SearchStatusBrowserSeparate> {
  @override
  final Iterable<Type> types = const [SearchStatusBrowserSeparate, _$SearchStatusBrowserSeparate];

  @override
  final String wireName = r'SearchStatusBrowserSeparate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SearchStatusBrowserSeparate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.available != null) {
      yield r'available';
      yield serializers.serialize(
        object.available,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SearchStatusBrowserSeparate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SearchStatusBrowserSeparateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.available = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SearchStatusBrowserSeparate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchStatusBrowserSeparateBuilder();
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


