import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbExtractField
void main() {
  final instance = KbExtractFieldBuilder();
  // TODO add properties to the builder and call build()

  group(KbExtractField, () {
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // What the field is called; the id's words when absent.
    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // What it means — searched, and told to the model.
    // String description
    test('to test the property `description`', () async {
      // TODO
    });

    // String section
    test('to test the property `section`', () async {
      // TODO
    });

    // String type (default value: 'string')
    test('to test the property `type`', () async {
      // TODO
    });

    // The choices of an `enum`.
    // BuiltList<String> values
    test('to test the property `values`', () async {
      // TODO
    });

    // The field may hold several values; otherwise two for one case are a conflict.
    // bool many (default value: false)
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

    // String unit
    test('to test the property `unit`', () async {
      // TODO
    });

    // Other words documents use for it: the first 15 are searched.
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

    // How to read it, in plain words: told to the model.
    // String guide
    test('to test the property `guide`', () async {
      // TODO
    });

    // The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+).
    // String sameAs
    test('to test the property `sameAs`', () async {
      // TODO
    });

  });
}
