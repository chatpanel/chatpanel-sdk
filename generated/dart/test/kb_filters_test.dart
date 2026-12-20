import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbFilters
void main() {
  final instance = KbFiltersBuilder();
  // TODO add properties to the builder and call build()

  group(KbFilters, () {
    // BuiltList<int> pages
    test('to test the property `pages`', () async {
      // TODO
    });

    // String label
    test('to test the property `label`', () async {
      // TODO
    });

    // String section
    test('to test the property `section`', () async {
      // TODO
    });

    // String form
    test('to test the property `form`', () async {
      // TODO
    });

    // BuiltList<String> types
    test('to test the property `types`', () async {
      // TODO
    });

    // BuiltList<String> docs
    test('to test the property `docs`', () async {
      // TODO
    });

    // Never these (gateway 0.207.0+).
    // BuiltList<String> notDocs
    test('to test the property `notDocs`', () async {
      // TODO
    });

    // Only documents with one of these tags (gateway 0.207.0+).
    // BuiltList<String> tags
    test('to test the property `tags`', () async {
      // TODO
    });

    // Never documents with one of these tags (gateway 0.207.0+).
    // BuiltList<String> notTags
    test('to test the property `notTags`', () async {
      // TODO
    });

    // `off`: look past the base's saved policy (gateway 0.207.0+).
    // String policy (default value: 'on')
    test('to test the property `policy`', () async {
      // TODO
    });

    // Read each document's version that held on this day (gateway 0.203.0+); without it, the one that holds now.
    // Date asOf
    test('to test the property `asOf`', () async {
      // TODO
    });

    // `all`: every version, the past ones marked `past` (gateway 0.203.0+).
    // String versions (default value: 'current')
    test('to test the property `versions`', () async {
      // TODO
    });

  });
}
