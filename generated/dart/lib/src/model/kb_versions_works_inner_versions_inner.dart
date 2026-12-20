//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_versions_works_inner_versions_inner.g.dart';

/// KbVersionsWorksInnerVersionsInner
///
/// Properties:
/// * [doc] 
/// * [title] 
/// * [seen] - When it was added: the latest day it can have begun, not the day it did.
/// * [checked] 
/// * [validFrom] 
/// * [validTo] 
/// * [holds] 
@BuiltValue()
abstract class KbVersionsWorksInnerVersionsInner implements Built<KbVersionsWorksInnerVersionsInner, KbVersionsWorksInnerVersionsInnerBuilder> {
  @BuiltValueField(wireName: r'doc')
  String get doc;

  @BuiltValueField(wireName: r'title')
  String get title;

  /// When it was added: the latest day it can have begun, not the day it did.
  @BuiltValueField(wireName: r'seen')
  int get seen;

  @BuiltValueField(wireName: r'checked')
  int? get checked;

  @BuiltValueField(wireName: r'validFrom')
  Date? get validFrom;

  @BuiltValueField(wireName: r'validTo')
  Date? get validTo;

  @BuiltValueField(wireName: r'holds')
  bool get holds;

  KbVersionsWorksInnerVersionsInner._();

  factory KbVersionsWorksInnerVersionsInner([void updates(KbVersionsWorksInnerVersionsInnerBuilder b)]) = _$KbVersionsWorksInnerVersionsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbVersionsWorksInnerVersionsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbVersionsWorksInnerVersionsInner> get serializer => _$KbVersionsWorksInnerVersionsInnerSerializer();
}

class _$KbVersionsWorksInnerVersionsInnerSerializer implements PrimitiveSerializer<KbVersionsWorksInnerVersionsInner> {
  @override
  final Iterable<Type> types = const [KbVersionsWorksInnerVersionsInner, _$KbVersionsWorksInnerVersionsInner];

  @override
  final String wireName = r'KbVersionsWorksInnerVersionsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbVersionsWorksInnerVersionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'doc';
    yield serializers.serialize(
      object.doc,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'seen';
    yield serializers.serialize(
      object.seen,
      specifiedType: const FullType(int),
    );
    if (object.checked != null) {
      yield r'checked';
      yield serializers.serialize(
        object.checked,
        specifiedType: const FullType(int),
      );
    }
    if (object.validFrom != null) {
      yield r'validFrom';
      yield serializers.serialize(
        object.validFrom,
        specifiedType: const FullType(Date),
      );
    }
    if (object.validTo != null) {
      yield r'validTo';
      yield serializers.serialize(
        object.validTo,
        specifiedType: const FullType(Date),
      );
    }
    yield r'holds';
    yield serializers.serialize(
      object.holds,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbVersionsWorksInnerVersionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbVersionsWorksInnerVersionsInnerBuilder result,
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
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'seen':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.seen = valueDes;
          break;
        case r'checked':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.checked = valueDes;
          break;
        case r'validFrom':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.validFrom = valueDes;
          break;
        case r'validTo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.validTo = valueDes;
          break;
        case r'holds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.holds = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbVersionsWorksInnerVersionsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbVersionsWorksInnerVersionsInnerBuilder();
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


