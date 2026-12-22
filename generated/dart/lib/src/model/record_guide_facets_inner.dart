//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/record_guide_facets_inner_values_inner.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'record_guide_facets_inner.g.dart';

/// RecordGuideFacetsInner
///
/// Properties:
/// * [facet] 
/// * [label] 
/// * [note] 
/// * [values] 
@BuiltValue()
abstract class RecordGuideFacetsInner implements Built<RecordGuideFacetsInner, RecordGuideFacetsInnerBuilder> {
  @BuiltValueField(wireName: r'facet')
  String get facet;

  @BuiltValueField(wireName: r'label')
  String get label;

  @BuiltValueField(wireName: r'note')
  String? get note;

  @BuiltValueField(wireName: r'values')
  BuiltList<RecordGuideFacetsInnerValuesInner> get values;

  RecordGuideFacetsInner._();

  factory RecordGuideFacetsInner([void updates(RecordGuideFacetsInnerBuilder b)]) = _$RecordGuideFacetsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecordGuideFacetsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecordGuideFacetsInner> get serializer => _$RecordGuideFacetsInnerSerializer();
}

class _$RecordGuideFacetsInnerSerializer implements PrimitiveSerializer<RecordGuideFacetsInner> {
  @override
  final Iterable<Type> types = const [RecordGuideFacetsInner, _$RecordGuideFacetsInner];

  @override
  final String wireName = r'RecordGuideFacetsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecordGuideFacetsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'facet';
    yield serializers.serialize(
      object.facet,
      specifiedType: const FullType(String),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
    if (object.note != null) {
      yield r'note';
      yield serializers.serialize(
        object.note,
        specifiedType: const FullType(String),
      );
    }
    yield r'values';
    yield serializers.serialize(
      object.values,
      specifiedType: const FullType(BuiltList, [FullType(RecordGuideFacetsInnerValuesInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecordGuideFacetsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecordGuideFacetsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'facet':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.facet = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        case r'values':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(RecordGuideFacetsInnerValuesInner)]),
          ) as BuiltList<RecordGuideFacetsInnerValuesInner>;
          result.values.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecordGuideFacetsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecordGuideFacetsInnerBuilder();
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


