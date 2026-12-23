import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for WebSearchInquiry
void main() {
  final instance = WebSearchInquiryBuilder();
  // TODO add properties to the builder and call build()

  group(WebSearchInquiry, () {
    // Every query that was asked, in order — the question as written first.
    // BuiltList<String> queries
    test('to test the property `queries`', () async {
      // TODO
    });

    // Rounds of searching and reading.
    // int rounds
    test('to test the property `rounds`', () async {
      // TODO
    });

    // Pages opened and read (`full`, `parts` or `cut`).
    // int read
    test('to test the property `read`', () async {
      // TODO
    });

    // Pages reached by following one link from an index page.
    // int hops
    test('to test the property `hops`', () async {
      // TODO
    });

    // Whether what was read carries the question — the model's verdict when there is one, else the rule's (the share of the question's words the pages read carry).
    // bool covered
    test('to test the property `covered`', () async {
      // TODO
    });

    // `yes`, `partly` or `no` when a model on the host judged the pages; empty when none did. The gateway's own route asks no model (0.245.x): empty.
    // String verdict
    test('to test the property `verdict`', () async {
      // TODO
    });

    // The share of the question's words the pages read carry. Absent when nothing came back.
    // num share
    test('to test the property `share`', () async {
      // TODO
    });

    // Figures the question is about that two or more sources state.
    // BuiltList<WebSearchInquiryAgreeInner> agree
    test('to test the property `agree`', () async {
      // TODO
    });

    // One unit with different values across sources — offered to be checked, never settled here.
    // BuiltList<WebSearchInquiryDifferInner> differ
    test('to test the property `differ`', () async {
      // TODO
    });

    // What the inbound cleaner met in the pages, by code and count only — never the text.
    // BuiltList<WebSearchInquiryFindingsInner> findings
    test('to test the property `findings`', () async {
      // TODO
    });

    // How many times the cleaner found text addressed to an assistant rather than a reader (the `addressed-to-assistant` finding). The text is still returned, as data.
    // int flagged
    test('to test the property `flagged`', () async {
      // TODO
    });

    // num ms
    test('to test the property `ms`', () async {
      // TODO
    });

  });
}
