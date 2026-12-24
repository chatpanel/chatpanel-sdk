import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbDocument
void main() {
  final instance = KbDocumentBuilder();
  // TODO add properties to the builder and call build()

  group(KbDocument, () {
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // int pages
    test('to test the property `pages`', () async {
      // TODO
    });

    // Pages past the reader's limit: in the file, not in the index (gateway 0.199.0+).
    // int unread
    test('to test the property `unread`', () async {
      // TODO
    });

    // The pages that were read, when only some were asked for.
    // String only
    test('to test the property `only`', () async {
      // TODO
    });

    // KbDocumentTables tables
    test('to test the property `tables`', () async {
      // TODO
    });

    // BuiltList<KbGuide> guides
    test('to test the property `guides`', () async {
      // TODO
    });

    // Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight.
    // BuiltList<int> doubts
    test('to test the property `doubts`', () async {
      // TODO
    });

    // Pages whose words were read off a picture: a scan, or a page whose text layer is not words.
    // BuiltList<int> offPicture
    test('to test the property `offPicture`', () async {
      // TODO
    });

    // Of them, those written out by the model the base names.
    // BuiltList<KbDocumentSeenPagesInner> seenPages
    test('to test the property `seenPages`', () async {
      // TODO
    });

    // KbDocumentPictures pictures
    test('to test the property `pictures`', () async {
      // TODO
    });

    // Passages.
    // int chunks
    test('to test the property `chunks`', () async {
      // TODO
    });

    // String type
    test('to test the property `type`', () async {
      // TODO
    });

    // KbDocumentSource source_
    test('to test the property `source_`', () async {
      // TODO
    });

    // int addedAt
    test('to test the property `addedAt`', () async {
      // TODO
    });

    // What it is a version of.
    // String work
    test('to test the property `work`', () async {
      // TODO
    });

    // When the same content was last added again.
    // int checkedAt
    test('to test the property `checkedAt`', () async {
      // TODO
    });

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

    // Where it is published.
    // String official
    test('to test the property `official`', () async {
      // TODO
    });

    // bool excluded
    test('to test the property `excluded`', () async {
      // TODO
    });

    // KbStanding standing
    test('to test the property `standing`', () async {
      // TODO
    });

    // Another version holds now, or it has ended: kept, and left out of a search that does not ask for it.
    // bool past
    test('to test the property `past`', () async {
      // TODO
    });

  });
}
