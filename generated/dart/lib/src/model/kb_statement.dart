//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_statement_numbers.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_statement.g.dart';

/// KbStatement
///
/// Properties:
/// * [text] 
/// * [before] 
/// * [after] 
/// * [page] 
/// * [pageBefore] 
/// * [section] 
/// * [chunk] 
/// * [numbers] 
@BuiltValue()
abstract class KbStatement implements Built<KbStatement, KbStatementBuilder> {
  @BuiltValueField(wireName: r'text')
  String? get text;

  @BuiltValueField(wireName: r'before')
  String? get before;

  @BuiltValueField(wireName: r'after')
  String? get after;

  @BuiltValueField(wireName: r'page')
  int? get page;

  @BuiltValueField(wireName: r'pageBefore')
  int? get pageBefore;

  @BuiltValueField(wireName: r'section')
  String? get section;

  @BuiltValueField(wireName: r'chunk')
  String? get chunk;

  @BuiltValueField(wireName: r'numbers')
  KbStatementNumbers? get numbers;

  KbStatement._();

  factory KbStatement([void updates(KbStatementBuilder b)]) = _$KbStatement;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbStatementBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbStatement> get serializer => _$KbStatementSerializer();
}

class _$KbStatementSerializer implements PrimitiveSerializer<KbStatement> {
  @override
  final Iterable<Type> types = const [KbStatement, _$KbStatement];

  @override
  final String wireName = r'KbStatement';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbStatement object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
    if (object.before != null) {
      yield r'before';
      yield serializers.serialize(
        object.before,
        specifiedType: const FullType(String),
      );
    }
    if (object.after != null) {
      yield r'after';
      yield serializers.serialize(
        object.after,
        specifiedType: const FullType(String),
      );
    }
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
    if (object.pageBefore != null) {
      yield r'pageBefore';
      yield serializers.serialize(
        object.pageBefore,
        specifiedType: const FullType(int),
      );
    }
    if (object.section != null) {
      yield r'section';
      yield serializers.serialize(
        object.section,
        specifiedType: const FullType(String),
      );
    }
    if (object.chunk != null) {
      yield r'chunk';
      yield serializers.serialize(
        object.chunk,
        specifiedType: const FullType(String),
      );
    }
    if (object.numbers != null) {
      yield r'numbers';
      yield serializers.serialize(
        object.numbers,
        specifiedType: const FullType(KbStatementNumbers),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbStatement object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbStatementBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        case r'before':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.before = valueDes;
          break;
        case r'after':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.after = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.page = valueDes;
          break;
        case r'pageBefore':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.pageBefore = valueDes;
          break;
        case r'section':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.section = valueDes;
          break;
        case r'chunk':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.chunk = valueDes;
          break;
        case r'numbers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbStatementNumbers),
          ) as KbStatementNumbers?;
          if (valueDes == null) continue;
          result.numbers.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbStatement deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbStatementBuilder();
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


