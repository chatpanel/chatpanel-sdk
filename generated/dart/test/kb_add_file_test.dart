import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbAddFile
void main() {
  final instance = KbAddFileBuilder();
  // TODO add properties to the builder and call build()

  group(KbAddFile, () {
    // String path
    test('to test the property `path`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+).
    // String url
    test('to test the property `url`', () async {
      // TODO
    });

    // Read only these pages of it — `1-386`, `2, 10-14`; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+).
    // String pages
    test('to test the property `pages`', () async {
      // TODO
    });

    // What it is a version of, when its address does not say: editions published at addresses of their own.
    // String work
    test('to test the property `work`', () async {
      // TODO
    });

    // The day it took effect. Without one, the day it was first added stands in.
    // Date validFrom
    test('to test the property `validFrom`', () async {
      // TODO
    });

    // The first day it no longer holds.
    // Date validTo
    test('to test the property `validTo`', () async {
      // TODO
    });

    // The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+).
    // BuiltList<String> tags
    test('to test the property `tags`', () async {
      // TODO
    });

    // Published, not adopted: it holds on no day (gateway 0.207.0+).
    // bool proposed
    test('to test the property `proposed`', () async {
      // TODO
    });

    // What its dates rest on (gateway 0.207.0+).
    // String basis
    test('to test the property `basis`', () async {
      // TODO
    });

  });
}
