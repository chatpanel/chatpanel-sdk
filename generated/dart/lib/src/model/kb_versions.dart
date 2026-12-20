//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_versions_works_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_versions.g.dart';

/// KbVersions
///
/// Properties:
/// * [works] 
@BuiltValue()
abstract class KbVersions implements Built<KbVersions, KbVersionsBuilder> {
  @BuiltValueField(wireName: r'works')
  BuiltList<KbVersionsWorksInner> get works;

  KbVersions._();

  factory KbVersions([void updates(KbVersionsBuilder b)]) = _$KbVersions;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbVersionsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbVersions> get serializer => _$KbVersionsSerializer();
}

class _$KbVersionsSerializer implements PrimitiveSerializer<KbVersions> {
  @override
  final Iterable<Type> types = const [KbVersions, _$KbVersions];

  @override
  final String wireName = r'KbVersions';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbVersions object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'works';
    yield serializers.serialize(
      object.works,
      specifiedType: const FullType(BuiltList, [FullType(KbVersionsWorksInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbVersions object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbVersionsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'works':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbVersionsWorksInner)]),
          ) as BuiltList<KbVersionsWorksInner>;
          result.works.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbVersions deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbVersionsBuilder();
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


