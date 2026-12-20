//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_pictures_request.g.dart';

/// KbPicturesRequest
///
/// Properties:
/// * [model] - A model that can look at a picture (from `GET /v1/models`).
/// * [docs] - Only these documents.
/// * [limit] - At most this many pictures in this call.
/// * [parallel] 
/// * [again] - Look at every picture afresh.
/// * [cloud] - The pictures may leave this machine.
@BuiltValue()
abstract class KbPicturesRequest implements Built<KbPicturesRequest, KbPicturesRequestBuilder> {
  /// A model that can look at a picture (from `GET /v1/models`).
  @BuiltValueField(wireName: r'model')
  String get model;

  /// Only these documents.
  @BuiltValueField(wireName: r'docs')
  BuiltList<String>? get docs;

  /// At most this many pictures in this call.
  @BuiltValueField(wireName: r'limit')
  int? get limit;

  @BuiltValueField(wireName: r'parallel')
  int? get parallel;

  /// Look at every picture afresh.
  @BuiltValueField(wireName: r'again')
  bool? get again;

  /// The pictures may leave this machine.
  @BuiltValueField(wireName: r'cloud')
  bool? get cloud;

  KbPicturesRequest._();

  factory KbPicturesRequest([void updates(KbPicturesRequestBuilder b)]) = _$KbPicturesRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbPicturesRequestBuilder b) => b
      ..parallel = 1
      ..again = false
      ..cloud = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbPicturesRequest> get serializer => _$KbPicturesRequestSerializer();
}

class _$KbPicturesRequestSerializer implements PrimitiveSerializer<KbPicturesRequest> {
  @override
  final Iterable<Type> types = const [KbPicturesRequest, _$KbPicturesRequest];

  @override
  final String wireName = r'KbPicturesRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbPicturesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'model';
    yield serializers.serialize(
      object.model,
      specifiedType: const FullType(String),
    );
    if (object.docs != null) {
      yield r'docs';
      yield serializers.serialize(
        object.docs,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.limit != null) {
      yield r'limit';
      yield serializers.serialize(
        object.limit,
        specifiedType: const FullType(int),
      );
    }
    if (object.parallel != null) {
      yield r'parallel';
      yield serializers.serialize(
        object.parallel,
        specifiedType: const FullType(int),
      );
    }
    if (object.again != null) {
      yield r'again';
      yield serializers.serialize(
        object.again,
        specifiedType: const FullType(bool),
      );
    }
    if (object.cloud != null) {
      yield r'cloud';
      yield serializers.serialize(
        object.cloud,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbPicturesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbPicturesRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.model = valueDes;
          break;
        case r'docs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.docs.replace(valueDes);
          break;
        case r'limit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.limit = valueDes;
          break;
        case r'parallel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.parallel = valueDes;
          break;
        case r'again':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.again = valueDes;
          break;
        case r'cloud':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.cloud = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbPicturesRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbPicturesRequestBuilder();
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


