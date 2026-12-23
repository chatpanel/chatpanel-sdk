//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/search_status_browser_own.dart';
import 'package:chatpanel/src/model/search_status_browser_separate.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'search_status_browser.g.dart';

/// Which browser, if any, reads a results page that refused a plain request. Since gateway 0.243.0.
///
/// Properties:
/// * [setting] - What the person chose: `own` (the default) · `separate` · `off`.
/// * [lane] - What reads them now: `own` (their browser, in the background) · `separate` (the gateway's own profile) · `http` (no browser).
/// * [says] - The same in a sentence, for a person.
/// * [own] 
/// * [separate] 
@BuiltValue()
abstract class SearchStatusBrowser implements Built<SearchStatusBrowser, SearchStatusBrowserBuilder> {
  /// What the person chose: `own` (the default) · `separate` · `off`.
  @BuiltValueField(wireName: r'setting')
  String? get setting;

  /// What reads them now: `own` (their browser, in the background) · `separate` (the gateway's own profile) · `http` (no browser).
  @BuiltValueField(wireName: r'lane')
  String? get lane;

  /// The same in a sentence, for a person.
  @BuiltValueField(wireName: r'says')
  String? get says;

  @BuiltValueField(wireName: r'own')
  SearchStatusBrowserOwn? get own;

  @BuiltValueField(wireName: r'separate')
  SearchStatusBrowserSeparate? get separate;

  SearchStatusBrowser._();

  factory SearchStatusBrowser([void updates(SearchStatusBrowserBuilder b)]) = _$SearchStatusBrowser;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SearchStatusBrowserBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SearchStatusBrowser> get serializer => _$SearchStatusBrowserSerializer();
}

class _$SearchStatusBrowserSerializer implements PrimitiveSerializer<SearchStatusBrowser> {
  @override
  final Iterable<Type> types = const [SearchStatusBrowser, _$SearchStatusBrowser];

  @override
  final String wireName = r'SearchStatusBrowser';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SearchStatusBrowser object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.setting != null) {
      yield r'setting';
      yield serializers.serialize(
        object.setting,
        specifiedType: const FullType(String),
      );
    }
    if (object.lane != null) {
      yield r'lane';
      yield serializers.serialize(
        object.lane,
        specifiedType: const FullType(String),
      );
    }
    if (object.says != null) {
      yield r'says';
      yield serializers.serialize(
        object.says,
        specifiedType: const FullType(String),
      );
    }
    if (object.own != null) {
      yield r'own';
      yield serializers.serialize(
        object.own,
        specifiedType: const FullType(SearchStatusBrowserOwn),
      );
    }
    if (object.separate != null) {
      yield r'separate';
      yield serializers.serialize(
        object.separate,
        specifiedType: const FullType(SearchStatusBrowserSeparate),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SearchStatusBrowser object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SearchStatusBrowserBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'setting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.setting = valueDes;
          break;
        case r'lane':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lane = valueDes;
          break;
        case r'says':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.says = valueDes;
          break;
        case r'own':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SearchStatusBrowserOwn),
          ) as SearchStatusBrowserOwn?;
          if (valueDes == null) continue;
          result.own.replace(valueDes);
          break;
        case r'separate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SearchStatusBrowserSeparate),
          ) as SearchStatusBrowserSeparate?;
          if (valueDes == null) continue;
          result.separate.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SearchStatusBrowser deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchStatusBrowserBuilder();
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


