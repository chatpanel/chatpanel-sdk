//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_reveal_request.g.dart';

/// A document id, the index of a kept folder, or nothing (the base's folder).
///
/// Properties:
/// * [doc] 
/// * [source_] 
@BuiltValue()
abstract class KbRevealRequest implements Built<KbRevealRequest, KbRevealRequestBuilder> {
  @BuiltValueField(wireName: r'doc')
  String? get doc;

  @BuiltValueField(wireName: r'source')
  int? get source_;

  KbRevealRequest._();

  factory KbRevealRequest([void updates(KbRevealRequestBuilder b)]) = _$KbRevealRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbRevealRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbRevealRequest> get serializer => _$KbRevealRequestSerializer();
}

class _$KbRevealRequestSerializer implements PrimitiveSerializer<KbRevealRequest> {
  @override
  final Iterable<Type> types = const [KbRevealRequest, _$KbRevealRequest];

  @override
  final String wireName = r'KbRevealRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbRevealRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.doc != null) {
      yield r'doc';
      yield serializers.serialize(
        object.doc,
        specifiedType: const FullType(String),
      );
    }
    if (object.source_ != null) {
      yield r'source';
      yield serializers.serialize(
        object.source_,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbRevealRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbRevealRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'doc':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.doc = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.source_ = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbRevealRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbRevealRequestBuilder();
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


