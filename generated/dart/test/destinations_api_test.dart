import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for DestinationsApi
void main() {
  final instance = Chatpanel().getDestinationsApi();

  group(DestinationsApi, () {
    // Add one destination. A name already in use is refused (409), never overwritten.
    //
    //Future<DestinationSaved> destinationsAdd(DestinationInput destinationInput) async
    test('test destinationsAdd', () async {
      // TODO
    });

    // Remove one destination.
    //
    //Future<DestinationsDelete200Response> destinationsDelete(String id) async
    test('test destinationsDelete', () async {
      // TODO
    });

    // One destination. Never a key.
    //
    //Future<DestinationsGet200Response> destinationsGet(String id) async
    test('test destinationsGet', () async {
      // TODO
    });

    // The gateway's own models — every API provider and local agent it can route a turn to. Never a key.
    //
    // Each API destination says `hasKey` in place of its key, which is write-only. Edit them one at a time with `PUT`/`DELETE /v1/destinations/{id}` — never by replacing the whole list, so a client never deletes what another added. 
    //
    //Future<DestinationList> destinationsList() async
    test('test destinationsList', () async {
      // TODO
    });

    // Change one destination; an `id` in the body different from the path renames it.
    //
    // The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new `apiKey` and the key is dropped (`keyDropped: true`) — it was given for that host and is never sent to another. 
    //
    //Future<DestinationSaved> destinationsUpdate(String id, DestinationInput destinationInput) async
    test('test destinationsUpdate', () async {
      // TODO
    });

  });
}
