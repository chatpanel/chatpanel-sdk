import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbPassage
void main() {
  final instance = KbPassageBuilder();
  // TODO add properties to the builder and call build()

  group(KbPassage, () {
    // `<doc>#<n>`, or `note:<id>`.
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // String doc
    test('to test the property `doc`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // String kind
    test('to test the property `kind`', () async {
      // TODO
    });

    // int page
    test('to test the property `page`', () async {
      // TODO
    });

    // Past `page` when one sentence crosses a page break — the passage is the sentence whole.
    // int pageEnd
    test('to test the property `pageEnd`', () async {
      // TODO
    });

    // The page number printed on `page` (`'iv'`, `'17'`) — what a reader of the document calls it. Absent when none is printed.
    // String label
    test('to test the property `label`', () async {
      // TODO
    });

    // The printed number of `pageEnd`, when the passage crosses a page break.
    // String labelEnd
    test('to test the property `labelEnd`', () async {
      // TODO
    });

    // The heading path, ` › `-joined.
    // String section
    test('to test the property `section`', () async {
      // TODO
    });

    // What the passage is: running prose, mostly list items, or a table (a passage of its own, Markdown rows, cut only between rows with the header row repeated). Absent on a note.
    // String form
    test('to test the property `form`', () async {
      // TODO
    });

    // String text
    test('to test the property `text`', () async {
      // TODO
    });

    // KbTable table
    test('to test the property `table`', () async {
      // TODO
    });

    // int chars
    test('to test the property `chars`', () async {
      // TODO
    });

    // The fused rank score (RRF) — only its order means anything.
    // num score
    test('to test the property `score`', () async {
      // TODO
    });

    // Each lane's own score (`text`, `vector`, `rerank`), comparable within one query.
    // BuiltMap<String, num> scores
    test('to test the property `scores`', () async {
      // TODO
    });

    // num rerank
    test('to test the property `rerank`', () async {
      // TODO
    });

    // BuiltList<String> lanes
    test('to test the property `lanes`', () async {
      // TODO
    });

    // For a graph hit: the node(s) it was reached through.
    // BuiltList<String> via
    test('to test the property `via`', () async {
      // TODO
    });

    // As the model is told to write it: `[report.pdf p.12]`.
    // String cite
    test('to test the property `cite`', () async {
      // TODO
    });

    // Its document's.
    // BuiltList<String> tags
    test('to test the property `tags`', () async {
      // TODO
    });

    // Words a law removes, printed `((like this))`, followed across the passages they were cut into: `all` — nothing in this one is in force (a search puts it after what is, an extraction does not read it); `start` — it begins inside a removal that ends within it. Absent otherwise.
    // String struck
    test('to test the property `struck`', () async {
      // TODO
    });

    // What it is from: a document's type, or `meeting`, `note`, `chat` in the Library.
    // String type
    test('to test the property `type`', () async {
      // TODO
    });

    // Of one of the person's records, as a model is told it: `meeting, 2026-11-03`.
    // String origin
    test('to test the property `origin`', () async {
      // TODO
    });

    // Of one of the person's records.
    // int date
    test('to test the property `date`', () async {
      // TODO
    });

    // A note's.
    // String status
    test('to test the property `status`', () async {
      // TODO
    });

    // How many more passages of the same section say these very words (a caption on every sheet); only the first is returned.
    // int same
    test('to test the property `same`', () async {
      // TODO
    });

    // A note's passage ids.
    // BuiltList<String> cites
    test('to test the property `cites`', () async {
      // TODO
    });

  });
}
