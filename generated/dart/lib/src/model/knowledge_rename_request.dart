//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'knowledge_rename_request.g.dart';

/// KnowledgeRenameRequest
///
/// Properties:
/// * [name] 
@BuiltValue()
abstract class KnowledgeRenameRequest implements Built<KnowledgeRenameRequest, KnowledgeRenameRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  KnowledgeRenameRequest._();

  factory KnowledgeRenameRequest([void updates(KnowledgeRenameRequestBuilder b)]) = _$KnowledgeRenameRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KnowledgeRenameRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KnowledgeRenameRequest> get serializer => _$KnowledgeRenameRequestSerializer();
}

class _$KnowledgeRenameRequestSerializer implements PrimitiveSerializer<KnowledgeRenameRequest> {
  @override
  final Iterable<Type> types = const [KnowledgeRenameRequest, _$KnowledgeRenameRequest];

  @override
  final String wireName = r'KnowledgeRenameRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KnowledgeRenameRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KnowledgeRenameRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KnowledgeRenameRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KnowledgeRenameRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KnowledgeRenameRequestBuilder();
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


