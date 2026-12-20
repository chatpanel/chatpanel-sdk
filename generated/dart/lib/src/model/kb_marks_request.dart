//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_mark.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_marks_request.g.dart';

/// KbMarksRequest
///
/// Properties:
/// * [marks] 
@BuiltValue()
abstract class KbMarksRequest implements Built<KbMarksRequest, KbMarksRequestBuilder> {
  @BuiltValueField(wireName: r'marks')
  BuiltList<KbMark> get marks;

  KbMarksRequest._();

  factory KbMarksRequest([void updates(KbMarksRequestBuilder b)]) = _$KbMarksRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbMarksRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbMarksRequest> get serializer => _$KbMarksRequestSerializer();
}

class _$KbMarksRequestSerializer implements PrimitiveSerializer<KbMarksRequest> {
  @override
  final Iterable<Type> types = const [KbMarksRequest, _$KbMarksRequest];

  @override
  final String wireName = r'KbMarksRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbMarksRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'marks';
    yield serializers.serialize(
      object.marks,
      specifiedType: const FullType(BuiltList, [FullType(KbMark)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbMarksRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbMarksRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'marks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbMark)]),
          ) as BuiltList<KbMark>;
          result.marks.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbMarksRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbMarksRequestBuilder();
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


