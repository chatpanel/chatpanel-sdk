//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_card_strip_inner.g.dart';

/// KbCardStripInner
///
/// Properties:
/// * [section] 
/// * [doc] 
/// * [chars] 
/// * [share] 
/// * [table] 
@BuiltValue()
abstract class KbCardStripInner implements Built<KbCardStripInner, KbCardStripInnerBuilder> {
  @BuiltValueField(wireName: r'section')
  String? get section;

  @BuiltValueField(wireName: r'doc')
  String? get doc;

  @BuiltValueField(wireName: r'chars')
  int? get chars;

  @BuiltValueField(wireName: r'share')
  num? get share;

  @BuiltValueField(wireName: r'table')
  bool? get table;

  KbCardStripInner._();

  factory KbCardStripInner([void updates(KbCardStripInnerBuilder b)]) = _$KbCardStripInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCardStripInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCardStripInner> get serializer => _$KbCardStripInnerSerializer();
}

class _$KbCardStripInnerSerializer implements PrimitiveSerializer<KbCardStripInner> {
  @override
  final Iterable<Type> types = const [KbCardStripInner, _$KbCardStripInner];

  @override
  final String wireName = r'KbCardStripInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCardStripInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.section != null) {
      yield r'section';
      yield serializers.serialize(
        object.section,
        specifiedType: const FullType(String),
      );
    }
    if (object.doc != null) {
      yield r'doc';
      yield serializers.serialize(
        object.doc,
        specifiedType: const FullType(String),
      );
    }
    if (object.chars != null) {
      yield r'chars';
      yield serializers.serialize(
        object.chars,
        specifiedType: const FullType(int),
      );
    }
    if (object.share != null) {
      yield r'share';
      yield serializers.serialize(
        object.share,
        specifiedType: const FullType(num),
      );
    }
    if (object.table != null) {
      yield r'table';
      yield serializers.serialize(
        object.table,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCardStripInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCardStripInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'section':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.section = valueDes;
          break;
        case r'doc':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.doc = valueDes;
          break;
        case r'chars':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.chars = valueDes;
          break;
        case r'share':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.share = valueDes;
          break;
        case r'table':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.table = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCardStripInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCardStripInnerBuilder();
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


