//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_versions_works_inner_versions_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_versions_works_inner.g.dart';

/// KbVersionsWorksInner
///
/// Properties:
/// * [work] 
/// * [title] 
/// * [versions] 
@BuiltValue()
abstract class KbVersionsWorksInner implements Built<KbVersionsWorksInner, KbVersionsWorksInnerBuilder> {
  @BuiltValueField(wireName: r'work')
  String get work;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'versions')
  BuiltList<KbVersionsWorksInnerVersionsInner> get versions;

  KbVersionsWorksInner._();

  factory KbVersionsWorksInner([void updates(KbVersionsWorksInnerBuilder b)]) = _$KbVersionsWorksInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbVersionsWorksInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbVersionsWorksInner> get serializer => _$KbVersionsWorksInnerSerializer();
}

class _$KbVersionsWorksInnerSerializer implements PrimitiveSerializer<KbVersionsWorksInner> {
  @override
  final Iterable<Type> types = const [KbVersionsWorksInner, _$KbVersionsWorksInner];

  @override
  final String wireName = r'KbVersionsWorksInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbVersionsWorksInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'work';
    yield serializers.serialize(
      object.work,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'versions';
    yield serializers.serialize(
      object.versions,
      specifiedType: const FullType(BuiltList, [FullType(KbVersionsWorksInnerVersionsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbVersionsWorksInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbVersionsWorksInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'work':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.work = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'versions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbVersionsWorksInnerVersionsInner)]),
          ) as BuiltList<KbVersionsWorksInnerVersionsInner>;
          result.versions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbVersionsWorksInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbVersionsWorksInnerBuilder();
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


