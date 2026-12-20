//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_add_response_unchanged_inner.g.dart';

/// KbAddResponseUnchangedInner
///
/// Properties:
/// * [path] 
/// * [id] 
/// * [back] 
@BuiltValue()
abstract class KbAddResponseUnchangedInner implements Built<KbAddResponseUnchangedInner, KbAddResponseUnchangedInnerBuilder> {
  @BuiltValueField(wireName: r'path')
  String get path;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'back')
  bool? get back;

  KbAddResponseUnchangedInner._();

  factory KbAddResponseUnchangedInner([void updates(KbAddResponseUnchangedInnerBuilder b)]) = _$KbAddResponseUnchangedInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbAddResponseUnchangedInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbAddResponseUnchangedInner> get serializer => _$KbAddResponseUnchangedInnerSerializer();
}

class _$KbAddResponseUnchangedInnerSerializer implements PrimitiveSerializer<KbAddResponseUnchangedInner> {
  @override
  final Iterable<Type> types = const [KbAddResponseUnchangedInner, _$KbAddResponseUnchangedInner];

  @override
  final String wireName = r'KbAddResponseUnchangedInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbAddResponseUnchangedInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'path';
    yield serializers.serialize(
      object.path,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.back != null) {
      yield r'back';
      yield serializers.serialize(
        object.back,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbAddResponseUnchangedInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbAddResponseUnchangedInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.path = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'back':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.back = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbAddResponseUnchangedInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbAddResponseUnchangedInnerBuilder();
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


