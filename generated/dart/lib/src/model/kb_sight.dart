//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_sight.g.dart';

/// KbSight
///
/// Properties:
/// * [model] - `auto`, `off`, or the id of a model that can look at a page.
/// * [cloud] - Allow a model that runs outside this machine and network: the page is sent to it as it is.
@BuiltValue()
abstract class KbSight implements Built<KbSight, KbSightBuilder> {
  /// `auto`, `off`, or the id of a model that can look at a page.
  @BuiltValueField(wireName: r'model')
  String get model;

  /// Allow a model that runs outside this machine and network: the page is sent to it as it is.
  @BuiltValueField(wireName: r'cloud')
  bool? get cloud;

  KbSight._();

  factory KbSight([void updates(KbSightBuilder b)]) = _$KbSight;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbSightBuilder b) => b
      ..cloud = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbSight> get serializer => _$KbSightSerializer();
}

class _$KbSightSerializer implements PrimitiveSerializer<KbSight> {
  @override
  final Iterable<Type> types = const [KbSight, _$KbSight];

  @override
  final String wireName = r'KbSight';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbSight object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'model';
    yield serializers.serialize(
      object.model,
      specifiedType: const FullType(String),
    );
    if (object.cloud != null) {
      yield r'cloud';
      yield serializers.serialize(
        object.cloud,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbSight object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbSightBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.model = valueDes;
          break;
        case r'cloud':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.cloud = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbSight deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbSightBuilder();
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


