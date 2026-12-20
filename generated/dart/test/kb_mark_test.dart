import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbMark
void main() {
  final instance = KbMarkBuilder();
  // TODO add properties to the builder and call build()

  group(KbMark, () {
    // BuiltList<String> docs
    test('to test the property `docs`', () async {
      // TODO
    });

    // Every version of what is published there.
    // BuiltList<String> urls
    test('to test the property `urls`', () async {
      // TODO
    });

    // String withTag
    test('to test the property `withTag`', () async {
      // TODO
    });

    // BuiltList<String> tags
    test('to test the property `tags`', () async {
      // TODO
    });

    // BuiltList<String> addTags
    test('to test the property `addTags`', () async {
      // TODO
    });

    // BuiltList<String> removeTags
    test('to test the property `removeTags`', () async {
      // TODO
    });

    // Date validFrom
    test('to test the property `validFrom`', () async {
      // TODO
    });

    // Date validTo
    test('to test the property `validTo`', () async {
      // TODO
    });

    // What the dates rest on.
    // String basis
    test('to test the property `basis`', () async {
      // TODO
    });

    // Published, not adopted: it holds on no day.
    // bool proposed
    test('to test the property `proposed`', () async {
      // TODO
    });

    // Kept, and never read.
    // bool excluded
    test('to test the property `excluded`', () async {
      // TODO
    });

    // Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused.
    // String official
    test('to test the property `official`', () async {
      // TODO
    });

    // Why it is excluded.
    // String why
    test('to test the property `why`', () async {
      // TODO
    });

    // Pages that say where the rest is, beyond those found; or one found that is none (`off`). Replaces what was said before.
    // BuiltList<KbGuideMark> guides
    test('to test the property `guides`', () async {
      // TODO
    });

  });
}
