import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbWordCount
void main() {
  final instance = KbWordCountBuilder();
  // TODO add properties to the builder and call build()

  group(KbWordCount, () {
    // String word
    test('to test the property `word`', () async {
      // TODO
    });

    // How often it stands in the passages.
    // int places
    test('to test the property `places`', () async {
      // TODO
    });

    // On how many pages.
    // int pages
    test('to test the property `pages`', () async {
      // TODO
    });

    // The first of those pages.
    // BuiltList<int> true_
    test('to test the property `true_`', () async {
      // TODO
    });

    // The word with what is joined to it (`LR3`, `LR3-40 (M)`), the most frequent first.
    // BuiltList<KbWordCountFormsInner> forms
    test('to test the property `forms`', () async {
      // TODO
    });

    // Forms not listed.
    // int more
    test('to test the property `more`', () async {
      // TODO
    });

  });
}
