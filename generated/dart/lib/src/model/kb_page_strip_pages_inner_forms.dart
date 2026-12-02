//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_page_strip_pages_inner_forms.g.dart';

/// KbPageStripPagesInnerForms
///
/// Properties:
/// * [prose] 
/// * [list] 
/// * [table] 
@BuiltValue()
abstract class KbPageStripPagesInnerForms implements Built<KbPageStripPagesInnerForms, KbPageStripPagesInnerFormsBuilder> {
  @BuiltValueField(wireName: r'prose')
  int? get prose;

  @BuiltValueField(wireName: r'list')
  int? get list;

  @BuiltValueField(wireName: r'table')
  int? get table;

  KbPageStripPagesInnerForms._();

  factory KbPageStripPagesInnerForms([void updates(KbPageStripPagesInnerFormsBuilder b)]) = _$KbPageStripPagesInnerForms;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbPageStripPagesInnerFormsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbPageStripPagesInnerForms> get serializer => _$KbPageStripPagesInnerFormsSerializer();
}

class _$KbPageStripPagesInnerFormsSerializer implements PrimitiveSerializer<KbPageStripPagesInnerForms> {
  @override
  final Iterable<Type> types = const [KbPageStripPagesInnerForms, _$KbPageStripPagesInnerForms];

  @override
  final String wireName = r'KbPageStripPagesInnerForms';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbPageStripPagesInnerForms object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.prose != null) {
      yield r'prose';
      yield serializers.serialize(
        object.prose,
        specifiedType: const FullType(int),
      );
    }
    if (object.list != null) {
      yield r'list';
      yield serializers.serialize(
        object.list,
        specifiedType: const FullType(int),
      );
    }
    if (object.table != null) {
      yield r'table';
      yield serializers.serialize(
        object.table,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbPageStripPagesInnerForms object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbPageStripPagesInnerFormsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'prose':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.prose = valueDes;
          break;
        case r'list':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.list = valueDes;
          break;
        case r'table':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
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
  KbPageStripPagesInnerForms deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbPageStripPagesInnerFormsBuilder();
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


