import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for SearchStatusBrowser
void main() {
  final instance = SearchStatusBrowserBuilder();
  // TODO add properties to the builder and call build()

  group(SearchStatusBrowser, () {
    // What the person chose: `own` (the default) · `separate` · `off`.
    // String setting
    test('to test the property `setting`', () async {
      // TODO
    });

    // What reads them now: `own` (their browser, in the background) · `separate` (the gateway's own profile) · `http` (no browser).
    // String lane
    test('to test the property `lane`', () async {
      // TODO
    });

    // The same in a sentence, for a person.
    // String says
    test('to test the property `says`', () async {
      // TODO
    });

    // SearchStatusBrowserOwn own
    test('to test the property `own`', () async {
      // TODO
    });

    // SearchStatusBrowserSeparate separate
    test('to test the property `separate`', () async {
      // TODO
    });

  });
}
