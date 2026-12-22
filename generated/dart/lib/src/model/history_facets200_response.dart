//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/record_guide.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'history_facets200_response.g.dart';

/// HistoryFacets200Response
///
/// Properties:
/// * [ok] 
/// * [id] 
/// * [facets] - The compact facets stored for search (people, says, saysBy, contains, topics, acts).
/// * [guide] 
@BuiltValue()
abstract class HistoryFacets200Response implements Built<HistoryFacets200Response, HistoryFacets200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'id')
  String get id;

  /// The compact facets stored for search (people, says, saysBy, contains, topics, acts).
  @BuiltValueField(wireName: r'facets')
  BuiltMap<String, JsonObject?>? get facets;

  @BuiltValueField(wireName: r'guide')
  RecordGuide get guide;

  HistoryFacets200Response._();

  factory HistoryFacets200Response([void updates(HistoryFacets200ResponseBuilder b)]) = _$HistoryFacets200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HistoryFacets200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HistoryFacets200Response> get serializer => _$HistoryFacets200ResponseSerializer();
}

class _$HistoryFacets200ResponseSerializer implements PrimitiveSerializer<HistoryFacets200Response> {
  @override
  final Iterable<Type> types = const [HistoryFacets200Response, _$HistoryFacets200Response];

  @override
  final String wireName = r'HistoryFacets200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HistoryFacets200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.facets != null) {
      yield r'facets';
      yield serializers.serialize(
        object.facets,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    yield r'guide';
    yield serializers.serialize(
      object.guide,
      specifiedType: const FullType(RecordGuide),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HistoryFacets200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HistoryFacets200ResponseBuilder result,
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
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'facets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.facets.replace(valueDes);
          break;
        case r'guide':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecordGuide),
          ) as RecordGuide;
          result.guide = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HistoryFacets200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HistoryFacets200ResponseBuilder();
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


