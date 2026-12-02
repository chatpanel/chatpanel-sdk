//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_whole_graph_edges_inner.g.dart';

/// KbWholeGraphEdgesInner
///
/// Properties:
/// * [from] 
/// * [to] 
/// * [kind] 
/// * [weight] 
@BuiltValue()
abstract class KbWholeGraphEdgesInner implements Built<KbWholeGraphEdgesInner, KbWholeGraphEdgesInnerBuilder> {
  @BuiltValueField(wireName: r'from')
  String? get from;

  @BuiltValueField(wireName: r'to')
  String? get to;

  @BuiltValueField(wireName: r'kind')
  String? get kind;

  @BuiltValueField(wireName: r'weight')
  num? get weight;

  KbWholeGraphEdgesInner._();

  factory KbWholeGraphEdgesInner([void updates(KbWholeGraphEdgesInnerBuilder b)]) = _$KbWholeGraphEdgesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbWholeGraphEdgesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbWholeGraphEdgesInner> get serializer => _$KbWholeGraphEdgesInnerSerializer();
}

class _$KbWholeGraphEdgesInnerSerializer implements PrimitiveSerializer<KbWholeGraphEdgesInner> {
  @override
  final Iterable<Type> types = const [KbWholeGraphEdgesInner, _$KbWholeGraphEdgesInner];

  @override
  final String wireName = r'KbWholeGraphEdgesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbWholeGraphEdgesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.from != null) {
      yield r'from';
      yield serializers.serialize(
        object.from,
        specifiedType: const FullType(String),
      );
    }
    if (object.to != null) {
      yield r'to';
      yield serializers.serialize(
        object.to,
        specifiedType: const FullType(String),
      );
    }
    if (object.kind != null) {
      yield r'kind';
      yield serializers.serialize(
        object.kind,
        specifiedType: const FullType(String),
      );
    }
    if (object.weight != null) {
      yield r'weight';
      yield serializers.serialize(
        object.weight,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbWholeGraphEdgesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbWholeGraphEdgesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.from = valueDes;
          break;
        case r'to':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.to = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.kind = valueDes;
          break;
        case r'weight':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.weight = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbWholeGraphEdgesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbWholeGraphEdgesInnerBuilder();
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


