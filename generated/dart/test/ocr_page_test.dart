import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for OcrPage
void main() {
  final instance = OcrPageBuilder();
  // TODO add properties to the builder and call build()

  group(OcrPage, () {
    // int page
    test('to test the property `page`', () async {
      // TODO
    });

    // Markdown, each table where it stood.
    // String text
    test('to test the property `text`', () async {
      // TODO
    });

    // The page's tables as data: `rows` and `cols` (how many), `head` (how many rows are the heading) and `cells`, each `{ r, c, rs?, cs?, text }`.
    // BuiltList<BuiltMap<String, JsonObject>> tables
    test('to test the property `tables`', () async {
      // TODO
    });

    // Why this page has no text.
    // String error
    test('to test the property `error`', () async {
      // TODO
    });

  });
}
