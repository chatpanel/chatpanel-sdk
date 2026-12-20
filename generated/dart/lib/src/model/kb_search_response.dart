//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_word_count.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_passage.dart';
import 'package:chatpanel/src/model/kb_search_response_lanes.dart';
import 'package:chatpanel/src/model/kb_unread.dart';
import 'package:chatpanel/src/model/kb_instructions.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_search_response.g.dart';

/// KbSearchResponse
///
/// Properties:
/// * [results] 
/// * [instructions] 
/// * [lanes] 
/// * [queries] - The query shapes searched.
/// * [ms] 
/// * [unread] - Pages this search could not see. Absent when there are none.
/// * [count] - One for each word of the request's `count`, in its order.
@BuiltValue()
abstract class KbSearchResponse implements Built<KbSearchResponse, KbSearchResponseBuilder> {
  @BuiltValueField(wireName: r'results')
  BuiltList<KbPassage> get results;

  @BuiltValueField(wireName: r'instructions')
  KbInstructions? get instructions;

  @BuiltValueField(wireName: r'lanes')
  KbSearchResponseLanes get lanes;

  /// The query shapes searched.
  @BuiltValueField(wireName: r'queries')
  BuiltList<String> get queries;

  @BuiltValueField(wireName: r'ms')
  num get ms;

  /// Pages this search could not see. Absent when there are none.
  @BuiltValueField(wireName: r'unread')
  BuiltList<KbUnread>? get unread;

  /// One for each word of the request's `count`, in its order.
  @BuiltValueField(wireName: r'count')
  BuiltList<KbWordCount>? get count;

  KbSearchResponse._();

  factory KbSearchResponse([void updates(KbSearchResponseBuilder b)]) = _$KbSearchResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbSearchResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbSearchResponse> get serializer => _$KbSearchResponseSerializer();
}

class _$KbSearchResponseSerializer implements PrimitiveSerializer<KbSearchResponse> {
  @override
  final Iterable<Type> types = const [KbSearchResponse, _$KbSearchResponse];

  @override
  final String wireName = r'KbSearchResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbSearchResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'results';
    yield serializers.serialize(
      object.results,
      specifiedType: const FullType(BuiltList, [FullType(KbPassage)]),
    );
    if (object.instructions != null) {
      yield r'instructions';
      yield serializers.serialize(
        object.instructions,
        specifiedType: const FullType(KbInstructions),
      );
    }
    yield r'lanes';
    yield serializers.serialize(
      object.lanes,
      specifiedType: const FullType(KbSearchResponseLanes),
    );
    yield r'queries';
    yield serializers.serialize(
      object.queries,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'ms';
    yield serializers.serialize(
      object.ms,
      specifiedType: const FullType(num),
    );
    if (object.unread != null) {
      yield r'unread';
      yield serializers.serialize(
        object.unread,
        specifiedType: const FullType(BuiltList, [FullType(KbUnread)]),
      );
    }
    if (object.count != null) {
      yield r'count';
      yield serializers.serialize(
        object.count,
        specifiedType: const FullType(BuiltList, [FullType(KbWordCount)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbSearchResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbSearchResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'results':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbPassage)]),
          ) as BuiltList<KbPassage>;
          result.results.replace(valueDes);
          break;
        case r'instructions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbInstructions),
          ) as KbInstructions?;
          if (valueDes == null) continue;
          result.instructions.replace(valueDes);
          break;
        case r'lanes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbSearchResponseLanes),
          ) as KbSearchResponseLanes;
          result.lanes.replace(valueDes);
          break;
        case r'queries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.queries.replace(valueDes);
          break;
        case r'ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.ms = valueDes;
          break;
        case r'unread':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbUnread)]),
          ) as BuiltList<KbUnread>?;
          if (valueDes == null) continue;
          result.unread.replace(valueDes);
          break;
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbWordCount)]),
          ) as BuiltList<KbWordCount>?;
          if (valueDes == null) continue;
          result.count.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbSearchResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbSearchResponseBuilder();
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


