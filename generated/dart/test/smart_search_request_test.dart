import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for SmartSearchRequest
void main() {
  final instance = SmartSearchRequestBuilder();
  // TODO add properties to the builder and call build()

  group(SmartSearchRequest, () {
    // RecordType type
    test('to test the property `type`', () async {
      // TODO
    });

    // ms since epoch
    // int since
    test('to test the property `since`', () async {
      // TODO
    });

    // ms since epoch
    // int before
    test('to test the property `before`', () async {
      // TODO
    });

    // int limit (default value: 10)
    test('to test the property `limit`', () async {
      // TODO
    });

    // The natural-language question.
    // String question
    test('to test the property `question`', () async {
      // TODO
    });

    // 2–4 keyword phrasings of your own; they lead.
    // BuiltList<String> queries
    test('to test the property `queries`', () async {
      // TODO
    });

    // int maxQueries (default value: 4)
    test('to test the property `maxQueries`', () async {
      // TODO
    });

    // SmartSearchRequestAllOfFacets facets
    test('to test the property `facets`', () async {
      // TODO
    });

  });
}
