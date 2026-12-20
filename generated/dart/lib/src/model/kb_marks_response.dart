//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_marks_response.g.dart';

/// KbMarksResponse
///
/// Properties:
/// * [changed] - Document ids.
/// * [missing] - Ids and addresses that name no document here.
/// * [kb] 
@BuiltValue()
abstract class KbMarksResponse implements Built<KbMarksResponse, KbMarksResponseBuilder> {
  /// Document ids.
  @BuiltValueField(wireName: r'changed')
  BuiltList<String> get changed;

  /// Ids and addresses that name no document here.
  @BuiltValueField(wireName: r'missing')
  BuiltList<String> get missing;

  @BuiltValueField(wireName: r'kb')
  KbStatus? get kb;

  KbMarksResponse._();

  factory KbMarksResponse([void updates(KbMarksResponseBuilder b)]) = _$KbMarksResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbMarksResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbMarksResponse> get serializer => _$KbMarksResponseSerializer();
}

class _$KbMarksResponseSerializer implements PrimitiveSerializer<KbMarksResponse> {
  @override
  final Iterable<Type> types = const [KbMarksResponse, _$KbMarksResponse];

  @override
  final String wireName = r'KbMarksResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbMarksResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'changed';
    yield serializers.serialize(
      object.changed,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'missing';
    yield serializers.serialize(
      object.missing,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.kb != null) {
      yield r'kb';
      yield serializers.serialize(
        object.kb,
        specifiedType: const FullType(KbStatus),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbMarksResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbMarksResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'changed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.changed.replace(valueDes);
          break;
        case r'missing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.missing.replace(valueDes);
          break;
        case r'kb':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbStatus),
          ) as KbStatus?;
          if (valueDes == null) continue;
          result.kb.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbMarksResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbMarksResponseBuilder();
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


