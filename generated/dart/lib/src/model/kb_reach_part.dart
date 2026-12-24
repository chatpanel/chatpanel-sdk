//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_reach_part.g.dart';

/// KbReachPart
///
/// Properties:
/// * [doc] 
/// * [path] - The headings it stands under, joined by ` › `.
/// * [when_] 
@BuiltValue()
abstract class KbReachPart implements Built<KbReachPart, KbReachPartBuilder> {
  @BuiltValueField(wireName: r'doc')
  String get doc;

  /// The headings it stands under, joined by ` › `.
  @BuiltValueField(wireName: r'path')
  String get path;

  @BuiltValueField(wireName: r'when')
  String? get when_;

  KbReachPart._();

  factory KbReachPart([void updates(KbReachPartBuilder b)]) = _$KbReachPart;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbReachPartBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbReachPart> get serializer => _$KbReachPartSerializer();
}

class _$KbReachPartSerializer implements PrimitiveSerializer<KbReachPart> {
  @override
  final Iterable<Type> types = const [KbReachPart, _$KbReachPart];

  @override
  final String wireName = r'KbReachPart';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbReachPart object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'doc';
    yield serializers.serialize(
      object.doc,
      specifiedType: const FullType(String),
    );
    yield r'path';
    yield serializers.serialize(
      object.path,
      specifiedType: const FullType(String),
    );
    if (object.when_ != null) {
      yield r'when';
      yield serializers.serialize(
        object.when_,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbReachPart object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbReachPartBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'doc':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.doc = valueDes;
          break;
        case r'path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.path = valueDes;
          break;
        case r'when':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.when_ = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbReachPart deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbReachPartBuilder();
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


