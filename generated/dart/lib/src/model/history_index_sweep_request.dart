//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'history_index_sweep_request.g.dart';

/// HistoryIndexSweepRequest
///
/// Properties:
/// * [apply] - Remove what is found. Default false (a dry run).
@BuiltValue()
abstract class HistoryIndexSweepRequest implements Built<HistoryIndexSweepRequest, HistoryIndexSweepRequestBuilder> {
  /// Remove what is found. Default false (a dry run).
  @BuiltValueField(wireName: r'apply')
  bool? get apply;

  HistoryIndexSweepRequest._();

  factory HistoryIndexSweepRequest([void updates(HistoryIndexSweepRequestBuilder b)]) = _$HistoryIndexSweepRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HistoryIndexSweepRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HistoryIndexSweepRequest> get serializer => _$HistoryIndexSweepRequestSerializer();
}

class _$HistoryIndexSweepRequestSerializer implements PrimitiveSerializer<HistoryIndexSweepRequest> {
  @override
  final Iterable<Type> types = const [HistoryIndexSweepRequest, _$HistoryIndexSweepRequest];

  @override
  final String wireName = r'HistoryIndexSweepRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HistoryIndexSweepRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.apply != null) {
      yield r'apply';
      yield serializers.serialize(
        object.apply,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    HistoryIndexSweepRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HistoryIndexSweepRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'apply':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.apply = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HistoryIndexSweepRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HistoryIndexSweepRequestBuilder();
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


