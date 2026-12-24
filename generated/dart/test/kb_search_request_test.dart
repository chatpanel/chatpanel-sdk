import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbSearchRequest
void main() {
  final instance = KbSearchRequestBuilder();
  // TODO add properties to the builder and call build()

  group(KbSearchRequest, () {
    // String query
    test('to test the property `query`', () async {
      // TODO
    });

    // int limit (default value: 10)
    test('to test the property `limit`', () async {
      // TODO
    });

    // Graph expansion of the best hits; 0 = off.
    // int hops (default value: 1)
    test('to test the property `hops`', () async {
      // TODO
    });

    // Only these documents.
    // BuiltList<String> docs
    test('to test the property `docs`', () async {
      // TODO
    });

    // The caller's own phrasings, searched too (a gateway before 0.259.0 reads the first 6).
    // BuiltList<String> queries
    test('to test the property `queries`', () async {
      // TODO
    });

    // Only passages that name one of these - a model, a plan, a part number - by itself, in a range (`C-4 through C-9`) or as its family.
    // BuiltList<String> about
    test('to test the property `about`', () async {
      // TODO
    });

    // `false`: skip the reranker.
    // bool rerank (default value: true)
    test('to test the property `rerank`', () async {
      // TODO
    });

    // Give each table passage its `table`, cell by cell, to draw it. `GET …/passages/{pid}` always has it.
    // bool tables (default value: false)
    test('to test the property `tables`', () async {
      // TODO
    });

    // Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case.
    // BuiltList<String> count
    test('to test the property `count`', () async {
      // TODO
    });

    // num budgetMs
    test('to test the property `budgetMs`', () async {
      // TODO
    });

    // KbFilters filters
    test('to test the property `filters`', () async {
      // TODO
    });

    // The order of authority, over the base's own: each step down costs a passage a few places.
    // BuiltList<KbPreferGroup> prefer
    test('to test the property `prefer`', () async {
      // TODO
    });

    // Record ids never to answer with (`chat:…`) — the conversation that is asking.
    // BuiltList<String> exclude
    test('to test the property `exclude`', () async {
      // TODO
    });

  });
}
