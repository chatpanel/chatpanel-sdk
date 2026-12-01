import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KnowledgeSync200Response
void main() {
  final instance = KnowledgeSync200ResponseBuilder();
  // TODO add properties to the builder and call build()

  group(KnowledgeSync200Response, () {
    // The folder as resolved (its real path).
    // String folder
    test('to test the property `folder`', () async {
      // TODO
    });

    // Files read for the first time: { id, title, pages, chunks, path }.
    // BuiltList<BuiltMap<String, JsonObject?>> added
    test('to test the property `added`', () async {
      // TODO
    });

    // Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }.
    // BuiltList<BuiltMap<String, JsonObject>> changed
    test('to test the property `changed`', () async {
      // TODO
    });

    // Files gone from the folder
    // BuiltList<String> removed
    test('to test the property `removed`', () async {
      // TODO
    });

    // Files unchanged — not opened.
    // int same
    test('to test the property `same`', () async {
      // TODO
    });

    // Files left out and why: { path, why }.
    // BuiltList<BuiltMap<String, JsonObject>> skipped
    test('to test the property `skipped`', () async {
      // TODO
    });

    // int embedded
    test('to test the property `embedded`', () async {
      // TODO
    });

    // True when this sync made the base.
    // bool made
    test('to test the property `made`', () async {
      // TODO
    });

    // The base's status after the sync.
    // BuiltMap<String, JsonObject?> kb
    test('to test the property `kb`', () async {
      // TODO
    });

    // int ms
    test('to test the property `ms`', () async {
      // TODO
    });

  });
}
