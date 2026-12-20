//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_word_count_forms_inner.g.dart';

/// KbWordCountFormsInner
///
/// Properties:
/// * [text] 
/// * [n] 
/// * [page] - Where it stands first.
/// * [id] - The passage it stands in first.
@BuiltValue()
abstract class KbWordCountFormsInner implements Built<KbWordCountFormsInner, KbWordCountFormsInnerBuilder> {
  @BuiltValueField(wireName: r'text')
  String get text;

  @BuiltValueField(wireName: r'n')
  int get n;

  /// Where it stands first.
  @BuiltValueField(wireName: r'page')
  int get page;

  /// The passage it stands in first.
  @BuiltValueField(wireName: r'id')
  String get id;

  KbWordCountFormsInner._();

  factory KbWordCountFormsInner([void updates(KbWordCountFormsInnerBuilder b)]) = _$KbWordCountFormsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbWordCountFormsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbWordCountFormsInner> get serializer => _$KbWordCountFormsInnerSerializer();
}

class _$KbWordCountFormsInnerSerializer implements PrimitiveSerializer<KbWordCountFormsInner> {
  @override
  final Iterable<Type> types = const [KbWordCountFormsInner, _$KbWordCountFormsInner];

  @override
  final String wireName = r'KbWordCountFormsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbWordCountFormsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    yield r'n';
    yield serializers.serialize(
      object.n,
      specifiedType: const FullType(int),
    );
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbWordCountFormsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbWordCountFormsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.n = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbWordCountFormsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbWordCountFormsInnerBuilder();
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


