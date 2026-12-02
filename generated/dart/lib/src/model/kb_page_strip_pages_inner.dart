//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_page_strip_pages_inner_forms.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_page_strip_pages_inner.g.dart';

/// KbPageStripPagesInner
///
/// Properties:
/// * [page] 
/// * [label] 
/// * [passages] 
/// * [chars] 
/// * [forms] 
@BuiltValue()
abstract class KbPageStripPagesInner implements Built<KbPageStripPagesInner, KbPageStripPagesInnerBuilder> {
  @BuiltValueField(wireName: r'page')
  int? get page;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'passages')
  int? get passages;

  @BuiltValueField(wireName: r'chars')
  int? get chars;

  @BuiltValueField(wireName: r'forms')
  KbPageStripPagesInnerForms? get forms;

  KbPageStripPagesInner._();

  factory KbPageStripPagesInner([void updates(KbPageStripPagesInnerBuilder b)]) = _$KbPageStripPagesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbPageStripPagesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbPageStripPagesInner> get serializer => _$KbPageStripPagesInnerSerializer();
}

class _$KbPageStripPagesInnerSerializer implements PrimitiveSerializer<KbPageStripPagesInner> {
  @override
  final Iterable<Type> types = const [KbPageStripPagesInner, _$KbPageStripPagesInner];

  @override
  final String wireName = r'KbPageStripPagesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbPageStripPagesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType(String),
      );
    }
    if (object.passages != null) {
      yield r'passages';
      yield serializers.serialize(
        object.passages,
        specifiedType: const FullType(int),
      );
    }
    if (object.chars != null) {
      yield r'chars';
      yield serializers.serialize(
        object.chars,
        specifiedType: const FullType(int),
      );
    }
    if (object.forms != null) {
      yield r'forms';
      yield serializers.serialize(
        object.forms,
        specifiedType: const FullType(KbPageStripPagesInnerForms),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbPageStripPagesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbPageStripPagesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.page = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        case r'passages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.passages = valueDes;
          break;
        case r'chars':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.chars = valueDes;
          break;
        case r'forms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbPageStripPagesInnerForms),
          ) as KbPageStripPagesInnerForms?;
          if (valueDes == null) continue;
          result.forms.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbPageStripPagesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbPageStripPagesInnerBuilder();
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


