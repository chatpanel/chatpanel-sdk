//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/history_links200_response_groups_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'history_links200_response.g.dart';

/// HistoryLinks200Response
///
/// Properties:
/// * [ok] 
/// * [ready] 
/// * [v] - The version of the rule that made them.
/// * [links] - `[id, other id, strength]`, each pair once.
/// * [groups] 
@BuiltValue()
abstract class HistoryLinks200Response implements Built<HistoryLinks200Response, HistoryLinks200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'ready')
  bool get ready;

  /// The version of the rule that made them.
  @BuiltValueField(wireName: r'v')
  int? get v;

  /// `[id, other id, strength]`, each pair once.
  @BuiltValueField(wireName: r'links')
  BuiltList<BuiltList<JsonObject?>> get links;

  @BuiltValueField(wireName: r'groups')
  BuiltList<HistoryLinks200ResponseGroupsInner> get groups;

  HistoryLinks200Response._();

  factory HistoryLinks200Response([void updates(HistoryLinks200ResponseBuilder b)]) = _$HistoryLinks200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HistoryLinks200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HistoryLinks200Response> get serializer => _$HistoryLinks200ResponseSerializer();
}

class _$HistoryLinks200ResponseSerializer implements PrimitiveSerializer<HistoryLinks200Response> {
  @override
  final Iterable<Type> types = const [HistoryLinks200Response, _$HistoryLinks200Response];

  @override
  final String wireName = r'HistoryLinks200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HistoryLinks200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'ready';
    yield serializers.serialize(
      object.ready,
      specifiedType: const FullType(bool),
    );
    if (object.v != null) {
      yield r'v';
      yield serializers.serialize(
        object.v,
        specifiedType: const FullType(int),
      );
    }
    yield r'links';
    yield serializers.serialize(
      object.links,
      specifiedType: const FullType(BuiltList, [FullType(BuiltList, [FullType.nullable(JsonObject)])]),
    );
    yield r'groups';
    yield serializers.serialize(
      object.groups,
      specifiedType: const FullType(BuiltList, [FullType(HistoryLinks200ResponseGroupsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HistoryLinks200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HistoryLinks200ResponseBuilder result,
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
        case r'ready':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ready = valueDes;
          break;
        case r'v':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.v = valueDes;
          break;
        case r'links':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BuiltList, [FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltList<JsonObject?>>;
          result.links.replace(valueDes);
          break;
        case r'groups':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(HistoryLinks200ResponseGroupsInner)]),
          ) as BuiltList<HistoryLinks200ResponseGroupsInner>;
          result.groups.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HistoryLinks200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HistoryLinks200ResponseBuilder();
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


