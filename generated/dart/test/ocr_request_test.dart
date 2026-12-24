import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for OcrRequest
void main() {
  final instance = OcrRequestBuilder();
  // TODO add properties to the builder and call build()

  group(OcrRequest, () {
    // The file name; the bytes decide what it is.
    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // The PDF or image, base64. At most 64 MB decoded.
    // String data
    test('to test the property `data`', () async {
      // TODO
    });

    // Which pages, 1-based. Absent: the first ones.
    // BuiltList<int> pages
    test('to test the property `pages`', () async {
      // TODO
    });

    // `auto` (the default), `system`, or a reader's `id`.
    // String reader
    test('to test the property `reader`', () async {
      // TODO
    });

    // `true` allows a reader outside this machine and network to be sent the page.
    // bool cloud
    test('to test the property `cloud`', () async {
      // TODO
    });

  });
}
