import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbSearchResponse
void main() {
  final instance = KbSearchResponseBuilder();
  // TODO add properties to the builder and call build()

  group(KbSearchResponse, () {
    // BuiltList<KbPassage> results
    test('to test the property `results`', () async {
      // TODO
    });

    // KbInstructions instructions
    test('to test the property `instructions`', () async {
      // TODO
    });

    // KbSearchResponseLanes lanes
    test('to test the property `lanes`', () async {
      // TODO
    });

    // The query shapes searched.
    // BuiltList<String> queries
    test('to test the property `queries`', () async {
      // TODO
    });

    // num ms
    test('to test the property `ms`', () async {
      // TODO
    });

    // Pages this search could not see. Absent when there are none.
    // BuiltList<KbUnread> unread
    test('to test the property `unread`', () async {
      // TODO
    });

    // One for each word of the request's `count`, in its order.
    // BuiltList<KbWordCount> count
    test('to test the property `count`', () async {
      // TODO
    });

  });
}
