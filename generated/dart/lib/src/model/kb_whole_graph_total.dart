//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_whole_graph_total.g.dart';

/// KbWholeGraphTotal
///
/// Properties:
/// * [nodes] 
/// * [edges] 
@BuiltValue()
abstract class KbWholeGraphTotal implements Built<KbWholeGraphTotal, KbWholeGraphTotalBuilder> {
  @BuiltValueField(wireName: r'nodes')
  int? get nodes;

  @BuiltValueField(wireName: r'edges')
  int? get edges;

  KbWholeGraphTotal._();

  factory KbWholeGraphTotal([void updates(KbWholeGraphTotalBuilder b)]) = _$KbWholeGraphTotal;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbWholeGraphTotalBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbWholeGraphTotal> get serializer => _$KbWholeGraphTotalSerializer();
}

class _$KbWholeGraphTotalSerializer implements PrimitiveSerializer<KbWholeGraphTotal> {
  @override
  final Iterable<Type> types = const [KbWholeGraphTotal, _$KbWholeGraphTotal];

  @override
  final String wireName = r'KbWholeGraphTotal';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbWholeGraphTotal object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.nodes != null) {
      yield r'nodes';
      yield serializers.serialize(
        object.nodes,
        specifiedType: const FullType(int),
      );
    }
    if (object.edges != null) {
      yield r'edges';
      yield serializers.serialize(
        object.edges,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbWholeGraphTotal object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbWholeGraphTotalBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'nodes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.nodes = valueDes;
          break;
        case r'edges':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.edges = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbWholeGraphTotal deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbWholeGraphTotalBuilder();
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


