import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for ErrorResponseErrorOneOf
void main() {
  final instance = ErrorResponseErrorOneOfBuilder();
  // TODO add properties to the builder and call build()

  group(ErrorResponseErrorOneOf, () {
    // String message
    test('to test the property `message`', () async {
      // TODO
    });

    // A stable machine word — `not_found`, `invalid_request`, `unavailable`, `auth`, `policy`, `sources_mine_only`, …
    // String type
    test('to test the property `type`', () async {
      // TODO
    });

    // A finer word when there is one — `agent_lane_token_required`, `org_policy`, `name_detection_failed`, `sources-mine-only`.
    // String code
    test('to test the property `code`', () async {
      // TODO
    });

    // With `name_detection_failed`: why — `error`, `timeout`, `starting`, `not-running`.
    // String reason
    test('to test the property `reason`', () async {
      // TODO
    });

  });
}
