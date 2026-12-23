import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for WebSearchResponse
void main() {
  final instance = WebSearchResponseBuilder();
  // TODO add properties to the builder and call build()

  group(WebSearchResponse, () {
    // BuiltList<WebSearchResult> results
    test('to test the property `results`', () async {
      // TODO
    });

    // SearXNG's direct answers, when it had any.
    // BuiltList<String> answers
    test('to test the property `answers`', () async {
      // TODO
    });

    // BuiltList<String> suggestions
    test('to test the property `suggestions`', () async {
      // TODO
    });

    // What was actually asked.
    // BuiltList<String> engines
    test('to test the property `engines`', () async {
      // TODO
    });

    // SearXNG engines that did not answer.
    // BuiltList<String> unresponsive
    test('to test the property `unresponsive`', () async {
      // TODO
    });

    // Layer-1 redaction removed something from the query.
    // bool redacted
    test('to test the property `redacted`', () async {
      // TODO
    });

    // The query as sent, when `redacted`.
    // String query
    test('to test the property `query`', () async {
      // TODO
    });

    // String provider
    test('to test the property `provider`', () async {
      // TODO
    });

    // num ms
    test('to test the property `ms`', () async {
      // TODO
    });

    // SearchTrail trail
    test('to test the property `trail`', () async {
      // TODO
    });

    // WebSearchResponseFanout fanout
    test('to test the property `fanout`', () async {
      // TODO
    });

    // WebSearchResponsePage page
    test('to test the property `page`', () async {
      // TODO
    });

    // A researched search (`deep`, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway's own words, for a caller to put OUTSIDE whatever it marks as page text.
    // String lead
    test('to test the property `lead`', () async {
      // TODO
    });

    // A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source's rank. Absent when there is nothing to compare. Since gateway 0.245.0.
    // String compare
    test('to test the property `compare`', () async {
      // TODO
    });

    // Present on a researched search (`deep`) only. Since gateway 0.245.0.
    // WebSearchInquiry inquiry
    test('to test the property `inquiry`', () async {
      // TODO
    });

  });
}
