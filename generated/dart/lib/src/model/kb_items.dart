//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_items_items_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_items.g.dart';

/// KbItems
///
/// Properties:
/// * [total] - How many match, over every page.
/// * [items] 
@BuiltValue()
abstract class KbItems implements Built<KbItems, KbItemsBuilder> {
  /// How many match, over every page.
  @BuiltValueField(wireName: r'total')
  int get total;

  @BuiltValueField(wireName: r'items')
  BuiltList<KbItemsItemsInner> get items;

  KbItems._();

  factory KbItems([void updates(KbItemsBuilder b)]) = _$KbItems;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbItemsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbItems> get serializer => _$KbItemsSerializer();
}

class _$KbItemsSerializer implements PrimitiveSerializer<KbItems> {
  @override
  final Iterable<Type> types = const [KbItems, _$KbItems];

  @override
  final String wireName = r'KbItems';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbItems object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(int),
    );
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(KbItemsItemsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbItems object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbItemsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.total = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbItemsItemsInner)]),
          ) as BuiltList<KbItemsItemsInner>;
          result.items.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbItems deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbItemsBuilder();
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


