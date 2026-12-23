//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'history_links200_response_groups_inner.g.dart';

/// HistoryLinks200ResponseGroupsInner
///
/// Properties:
/// * [label] 
/// * [ids] 
@BuiltValue()
abstract class HistoryLinks200ResponseGroupsInner implements Built<HistoryLinks200ResponseGroupsInner, HistoryLinks200ResponseGroupsInnerBuilder> {
  @BuiltValueField(wireName: r'label')
  String get label;

  @BuiltValueField(wireName: r'ids')
  BuiltList<String> get ids;

  HistoryLinks200ResponseGroupsInner._();

  factory HistoryLinks200ResponseGroupsInner([void updates(HistoryLinks200ResponseGroupsInnerBuilder b)]) = _$HistoryLinks200ResponseGroupsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HistoryLinks200ResponseGroupsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HistoryLinks200ResponseGroupsInner> get serializer => _$HistoryLinks200ResponseGroupsInnerSerializer();
}

class _$HistoryLinks200ResponseGroupsInnerSerializer implements PrimitiveSerializer<HistoryLinks200ResponseGroupsInner> {
  @override
  final Iterable<Type> types = const [HistoryLinks200ResponseGroupsInner, _$HistoryLinks200ResponseGroupsInner];

  @override
  final String wireName = r'HistoryLinks200ResponseGroupsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HistoryLinks200ResponseGroupsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
    yield r'ids';
    yield serializers.serialize(
      object.ids,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HistoryLinks200ResponseGroupsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HistoryLinks200ResponseGroupsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        case r'ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.ids.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HistoryLinks200ResponseGroupsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HistoryLinks200ResponseGroupsInnerBuilder();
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


