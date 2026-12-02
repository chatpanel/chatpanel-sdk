//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'extract_outline_entry.g.dart';

/// ExtractOutlineEntry
///
/// Properties:
/// * [title] 
/// * [page] - The page it points at (1-based); 0 when it points nowhere.
/// * [level] - 1 for a top-level entry, 2 under it.
@BuiltValue()
abstract class ExtractOutlineEntry implements Built<ExtractOutlineEntry, ExtractOutlineEntryBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  /// The page it points at (1-based); 0 when it points nowhere.
  @BuiltValueField(wireName: r'page')
  int get page;

  /// 1 for a top-level entry, 2 under it.
  @BuiltValueField(wireName: r'level')
  int get level;

  ExtractOutlineEntry._();

  factory ExtractOutlineEntry([void updates(ExtractOutlineEntryBuilder b)]) = _$ExtractOutlineEntry;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ExtractOutlineEntryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ExtractOutlineEntry> get serializer => _$ExtractOutlineEntrySerializer();
}

class _$ExtractOutlineEntrySerializer implements PrimitiveSerializer<ExtractOutlineEntry> {
  @override
  final Iterable<Type> types = const [ExtractOutlineEntry, _$ExtractOutlineEntry];

  @override
  final String wireName = r'ExtractOutlineEntry';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ExtractOutlineEntry object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    yield r'level';
    yield serializers.serialize(
      object.level,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ExtractOutlineEntry object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ExtractOutlineEntryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        case r'level':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.level = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ExtractOutlineEntry deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ExtractOutlineEntryBuilder();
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


