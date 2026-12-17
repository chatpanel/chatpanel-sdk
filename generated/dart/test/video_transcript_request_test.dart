import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for VideoTranscriptRequest
void main() {
  final instance = VideoTranscriptRequestBuilder();
  // TODO add properties to the builder and call build()

  group(VideoTranscriptRequest, () {
    // An http(s) link: a YouTube video, a media file, or a page that plays one.
    // String url
    test('to test the property `url`', () async {
      // TODO
    });

    // The full path of a video or audio file on this machine (the owner's own client, on this machine).
    // String path
    test('to test the property `path`', () async {
      // TODO
    });

    // With `url`: addresses the person's own tab saw the page's player load, tried before the page.
    // BuiltList<String> media
    test('to test the property `media`', () async {
      // TODO
    });

    // With `url`: what the page calls it.
    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // How long the answer may be held before it is 202.
    // int waitMs (default value: 20000)
    test('to test the property `waitMs`', () async {
      // TODO
    });

  });
}
