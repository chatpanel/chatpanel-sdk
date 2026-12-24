import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbSight
void main() {
  final instance = KbSightBuilder();
  // TODO add properties to the builder and call build()

  group(KbSight, () {
    // `auto`, `off`, or the id of a model that can look at a page.
    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // Allow a model that runs outside this machine and network: the page is sent to it as it is.
    // bool cloud (default value: false)
    test('to test the property `cloud`', () async {
      // TODO
    });

  });
}
