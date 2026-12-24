import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbTable
void main() {
  final instance = KbTableBuilder();
  // TODO add properties to the builder and call build()

  group(KbTable, () {
    // `p2862.1`: its page, and its place there.
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // int page
    test('to test the property `page`', () async {
      // TODO
    });

    // String caption
    test('to test the property `caption`', () async {
      // TODO
    });

    // int rows
    test('to test the property `rows`', () async {
      // TODO
    });

    // int cols
    test('to test the property `cols`', () async {
      // TODO
    });

    // How many of its first rows are headings.
    // int head
    test('to test the property `head`', () async {
      // TODO
    });

    // BuiltList<KbTableCell> cells
    test('to test the property `cells`', () async {
      // TODO
    });

    // BuiltList<KbTableNote> notes
    test('to test the property `notes`', () async {
      // TODO
    });

    // What its cells were known by: `ruled` drawn lines, `across` lines drawn only under its rows, `spaced` or `spacing` words lined up with white between them, `markup` the file's own, `seen` its layout from a model on this machine that was shown the page, every figure of it found in the page's own print. More may come.
    // String how
    test('to test the property `how`', () async {
      // TODO
    });

    // The reading was checked and held.
    // bool sure
    test('to test the property `sure`', () async {
      // TODO
    });

    // What did not hold, when it is not sure.
    // BuiltList<String> why
    test('to test the property `why`', () async {
      // TODO
    });

    // Where it stands on the page: left, bottom, right, top, in the page's points (a PDF).
    // BuiltList<num> box
    test('to test the property `box`', () async {
      // TODO
    });

    // The size of that page.
    // BuiltList<num> of_
    test('to test the property `of_`', () async {
      // TODO
    });

    // `[2, 3]`: the second of three pages it goes over.
    // BuiltList<int> part_
    test('to test the property `part_`', () async {
      // TODO
    });

    // The id of its first part.
    // String first
    test('to test the property `first`', () async {
      // TODO
    });

  });
}
