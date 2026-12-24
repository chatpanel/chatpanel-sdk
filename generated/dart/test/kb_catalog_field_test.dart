import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbCatalogField
void main() {
  final instance = KbCatalogFieldBuilder();
  // TODO add properties to the builder and call build()

  group(KbCatalogField, () {
    // Its own within the group; where groups share it, an extraction calls it `group/id`.
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // String meaning
    test('to test the property `meaning`', () async {
      // TODO
    });

    // String group
    test('to test the property `group`', () async {
      // TODO
    });

    // String type (default value: 'string')
    test('to test the property `type`', () async {
      // TODO
    });

    // String unit
    test('to test the property `unit`', () async {
      // TODO
    });

    // The choices of an `enum`: words, or `{ value, meaning }`.
    // BuiltList<KbCatalogFieldValuesInner> values
    test('to test the property `values`', () async {
      // TODO
    });

    // As returned: what each choice stands for.
    // BuiltMap<String, String> means
    test('to test the property `means`', () async {
      // TODO
    });

    // bool many
    test('to test the property `many`', () async {
      // TODO
    });

    // num min
    test('to test the property `min`', () async {
      // TODO
    });

    // num max
    test('to test the property `max`', () async {
      // TODO
    });

    // One of the few to read first.
    // bool core
    test('to test the property `core`', () async {
      // TODO
    });

    // The words documents use for it: searched.
    // BuiltList<String> terms
    test('to test the property `terms`', () async {
      // TODO
    });

    // What it is mistaken for: told to the model, never searched.
    // BuiltList<String> avoid
    test('to test the property `avoid`', () async {
      // TODO
    });

    // The headings documents usually set it out under: told to whoever chooses among titles.
    // BuiltList<String> headings
    test('to test the property `headings`', () async {
      // TODO
    });

    // String guide
    test('to test the property `guide`', () async {
      // TODO
    });

    // The id of the field it repeats.
    // String sameAs
    test('to test the property `sameAs`', () async {
      // TODO
    });

  });
}
