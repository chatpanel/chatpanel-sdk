//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_whole_graph_total.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_whole_graph_edges_inner.dart';
import 'package:chatpanel/src/model/kb_whole_graph_items_inner.dart';
import 'package:chatpanel/src/model/kb_whole_graph_communities_inner.dart';
import 'package:chatpanel/src/model/kb_whole_graph_nodes_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_whole_graph.g.dart';

/// KbWholeGraph
///
/// Properties:
/// * [nodes] 
/// * [edges] 
/// * [communities] 
/// * [total] 
/// * [items] - The Library only: every thing it holds, each beside the names it says.
@BuiltValue()
abstract class KbWholeGraph implements Built<KbWholeGraph, KbWholeGraphBuilder> {
  @BuiltValueField(wireName: r'nodes')
  BuiltList<KbWholeGraphNodesInner> get nodes;

  @BuiltValueField(wireName: r'edges')
  BuiltList<KbWholeGraphEdgesInner> get edges;

  @BuiltValueField(wireName: r'communities')
  BuiltList<KbWholeGraphCommunitiesInner> get communities;

  @BuiltValueField(wireName: r'total')
  KbWholeGraphTotal? get total;

  /// The Library only: every thing it holds, each beside the names it says.
  @BuiltValueField(wireName: r'items')
  BuiltList<KbWholeGraphItemsInner>? get items;

  KbWholeGraph._();

  factory KbWholeGraph([void updates(KbWholeGraphBuilder b)]) = _$KbWholeGraph;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbWholeGraphBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbWholeGraph> get serializer => _$KbWholeGraphSerializer();
}

class _$KbWholeGraphSerializer implements PrimitiveSerializer<KbWholeGraph> {
  @override
  final Iterable<Type> types = const [KbWholeGraph, _$KbWholeGraph];

  @override
  final String wireName = r'KbWholeGraph';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbWholeGraph object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'nodes';
    yield serializers.serialize(
      object.nodes,
      specifiedType: const FullType(BuiltList, [FullType(KbWholeGraphNodesInner)]),
    );
    yield r'edges';
    yield serializers.serialize(
      object.edges,
      specifiedType: const FullType(BuiltList, [FullType(KbWholeGraphEdgesInner)]),
    );
    yield r'communities';
    yield serializers.serialize(
      object.communities,
      specifiedType: const FullType(BuiltList, [FullType(KbWholeGraphCommunitiesInner)]),
    );
    if (object.total != null) {
      yield r'total';
      yield serializers.serialize(
        object.total,
        specifiedType: const FullType(KbWholeGraphTotal),
      );
    }
    if (object.items != null) {
      yield r'items';
      yield serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, [FullType(KbWholeGraphItemsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbWholeGraph object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbWholeGraphBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'nodes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbWholeGraphNodesInner)]),
          ) as BuiltList<KbWholeGraphNodesInner>;
          result.nodes.replace(valueDes);
          break;
        case r'edges':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbWholeGraphEdgesInner)]),
          ) as BuiltList<KbWholeGraphEdgesInner>;
          result.edges.replace(valueDes);
          break;
        case r'communities':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbWholeGraphCommunitiesInner)]),
          ) as BuiltList<KbWholeGraphCommunitiesInner>;
          result.communities.replace(valueDes);
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbWholeGraphTotal),
          ) as KbWholeGraphTotal?;
          if (valueDes == null) continue;
          result.total.replace(valueDes);
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbWholeGraphItemsInner)]),
          ) as BuiltList<KbWholeGraphItemsInner>?;
          if (valueDes == null) continue;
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
  KbWholeGraph deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbWholeGraphBuilder();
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


