//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'search_status_browser_own.g.dart';

/// SearchStatusBrowserOwn
///
/// Properties:
/// * [connected] 
/// * [reads] 
@BuiltValue()
abstract class SearchStatusBrowserOwn implements Built<SearchStatusBrowserOwn, SearchStatusBrowserOwnBuilder> {
  @BuiltValueField(wireName: r'connected')
  bool? get connected;

  @BuiltValueField(wireName: r'reads')
  bool? get reads;

  SearchStatusBrowserOwn._();

  factory SearchStatusBrowserOwn([void updates(SearchStatusBrowserOwnBuilder b)]) = _$SearchStatusBrowserOwn;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SearchStatusBrowserOwnBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SearchStatusBrowserOwn> get serializer => _$SearchStatusBrowserOwnSerializer();
}

class _$SearchStatusBrowserOwnSerializer implements PrimitiveSerializer<SearchStatusBrowserOwn> {
  @override
  final Iterable<Type> types = const [SearchStatusBrowserOwn, _$SearchStatusBrowserOwn];

  @override
  final String wireName = r'SearchStatusBrowserOwn';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SearchStatusBrowserOwn object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.connected != null) {
      yield r'connected';
      yield serializers.serialize(
        object.connected,
        specifiedType: const FullType(bool),
      );
    }
    if (object.reads != null) {
      yield r'reads';
      yield serializers.serialize(
        object.reads,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SearchStatusBrowserOwn object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SearchStatusBrowserOwnBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'connected':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.connected = valueDes;
          break;
        case r'reads':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reads = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SearchStatusBrowserOwn deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchStatusBrowserOwnBuilder();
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


