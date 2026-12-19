import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for BrowserAnnounce
void main() {
  final instance = BrowserAnnounceBuilder();
  // TODO add properties to the builder and call build()

  group(BrowserAnnounce, () {
    // String session
    test('to test the property `session`', () async {
      // TODO
    });

    // BrowserInfo browser
    test('to test the property `browser`', () async {
      // TODO
    });

    // String extension_
    test('to test the property `extension_`', () async {
      // TODO
    });

    // BuiltMap<String, JsonObject> spec
    test('to test the property `spec`', () async {
      // TODO
    });

    // String system
    test('to test the property `system`', () async {
      // TODO
    });

    // Optional — the full specs behind the dispatcher.
    // BuiltList<BuiltMap<String, JsonObject>> actions
    test('to test the property `actions`', () async {
      // TODO
    });

    // The browser also runs an agent task's browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions.
    // bool jobs (default value: false)
    test('to test the property `jobs`', () async {
      // TODO
    });

  });
}
