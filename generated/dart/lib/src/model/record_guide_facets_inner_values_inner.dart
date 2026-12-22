//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'record_guide_facets_inner_values_inner.g.dart';

/// RecordGuideFacetsInnerValuesInner
///
/// Properties:
/// * [value] 
/// * [label] 
/// * [count] 
@BuiltValue()
abstract class RecordGuideFacetsInnerValuesInner implements Built<RecordGuideFacetsInnerValuesInner, RecordGuideFacetsInnerValuesInnerBuilder> {
  @BuiltValueField(wireName: r'value')
  String? get value;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'count')
  int? get count;

  RecordGuideFacetsInnerValuesInner._();

  factory RecordGuideFacetsInnerValuesInner([void updates(RecordGuideFacetsInnerValuesInnerBuilder b)]) = _$RecordGuideFacetsInnerValuesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecordGuideFacetsInnerValuesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecordGuideFacetsInnerValuesInner> get serializer => _$RecordGuideFacetsInnerValuesInnerSerializer();
}

class _$RecordGuideFacetsInnerValuesInnerSerializer implements PrimitiveSerializer<RecordGuideFacetsInnerValuesInner> {
  @override
  final Iterable<Type> types = const [RecordGuideFacetsInnerValuesInner, _$RecordGuideFacetsInnerValuesInner];

  @override
  final String wireName = r'RecordGuideFacetsInnerValuesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecordGuideFacetsInnerValuesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.value != null) {
      yield r'value';
      yield serializers.serialize(
        object.value,
        specifiedType: const FullType(String),
      );
    }
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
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
    RecordGuideFacetsInnerValuesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecordGuideFacetsInnerValuesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.value = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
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
  RecordGuideFacetsInnerValuesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecordGuideFacetsInnerValuesInnerBuilder();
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


