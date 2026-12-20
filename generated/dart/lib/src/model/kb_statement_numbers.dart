//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_statement_numbers.g.dart';

/// A figure moved.
///
/// Properties:
/// * [before] 
/// * [after] 
@BuiltValue()
abstract class KbStatementNumbers implements Built<KbStatementNumbers, KbStatementNumbersBuilder> {
  @BuiltValueField(wireName: r'before')
  BuiltList<String>? get before;

  @BuiltValueField(wireName: r'after')
  BuiltList<String>? get after;

  KbStatementNumbers._();

  factory KbStatementNumbers([void updates(KbStatementNumbersBuilder b)]) = _$KbStatementNumbers;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbStatementNumbersBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbStatementNumbers> get serializer => _$KbStatementNumbersSerializer();
}

class _$KbStatementNumbersSerializer implements PrimitiveSerializer<KbStatementNumbers> {
  @override
  final Iterable<Type> types = const [KbStatementNumbers, _$KbStatementNumbers];

  @override
  final String wireName = r'KbStatementNumbers';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbStatementNumbers object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.before != null) {
      yield r'before';
      yield serializers.serialize(
        object.before,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.after != null) {
      yield r'after';
      yield serializers.serialize(
        object.after,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbStatementNumbers object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbStatementNumbersBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'before':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.before.replace(valueDes);
          break;
        case r'after':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.after.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbStatementNumbers deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbStatementNumbersBuilder();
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


