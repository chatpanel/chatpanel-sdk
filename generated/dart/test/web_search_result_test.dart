import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for WebSearchResult
void main() {
  final instance = WebSearchResultBuilder();
  // TODO add properties to the builder and call build()

  group(WebSearchResult, () {
    // int rank
    test('to test the property `rank`', () async {
      // TODO
    });

    // String url
    test('to test the property `url`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // String snippet
    test('to test the property `snippet`', () async {
      // TODO
    });

    // The engine that produced it (SearXNG: the first of `engines`; serp: the engine asked — `duckduckgo`, `startpage`, `bing`, or `api:<id>` for a search API such as `api:exa`). Since gateway 0.79.0 every result carries it; the provider id when nothing finer is known.
    // String engine
    test('to test the property `engine`', () async {
      // TODO
    });

    // The kind of door it came through: `gateway` · `searxng` · `api` (a search API) · `page` (a results page read) · `browser` (the person's own browser). A client meeting a value it does not know shows it as it is. Since gateway 0.79.0.
    // String via
    test('to test the property `via`', () async {
      // TODO
    });

    // Every engine that returned it — SearXNG's own, or (since gateway 0.233.0) the engines a fan-out asked.
    // BuiltList<String> engines
    test('to test the property `engines`', () async {
      // TODO
    });

    // SearXNG's fused score.
    // num score
    test('to test the property `score`', () async {
      // TODO
    });

    // String publishedDate
    test('to test the property `publishedDate`', () async {
      // TODO
    });

    // Present for the top `read` results. Never on a researched search (`deep`), whose results carry `text`.
    // ReadResponse read
    test('to test the property `read`', () async {
      // TODO
    });

    // A researched search (`deep`, gateway 0.245.0+): the source's date and how much of it was read, in the gateway's own words — and, for a page reached by following a link, the rank of the source that linked it.
    // String note
    test('to test the property `note`', () async {
      // TODO
    });

    // A researched search: how much of the source was read — `full` · `parts` (a long page: the passages that match the question) · `cut` (only its beginning could be read) · `engine` (not opened: the text the search engine sent) · `snippet` (it could not be read: the search snippet) · `unread` (not opened: the search snippet). A client meeting a value it does not know shows it as it is. Since gateway 0.245.0.
    // String state
    test('to test the property `state`', () async {
      // TODO
    });

    // A researched search: the source's date as `YYYY-MM-DD`, when the page or its result states one. Since gateway 0.245.0.
    // String date
    test('to test the property `date`', () async {
      // TODO
    });

    // A researched search: what was read of the page, for a `state` of `full`, `parts`, `cut` or `engine` — untrusted page text, as plain data. Absent for `snippet` and `unread`, whose words are in `snippet`. Since gateway 0.245.0.
    // String text
    test('to test the property `text`', () async {
      // TODO
    });

  });
}
