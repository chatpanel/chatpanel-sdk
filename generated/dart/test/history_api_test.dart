import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for HistoryApi
void main() {
  final instance = Chatpanel().getHistoryApi();

  group(HistoryApi, () {
    // One meeting, chat or note's facets and its guide.
    //
    // Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record's lines. Every line names its unit indices. A personal read, gated as every history read is. 
    //
    //Future<HistoryFacets200Response> historyFacets(String id) async
    test('test historyFacets', () async {
      // TODO
    });

    // One full warm record, optionally paged by characters.
    //
    //Future<HistoryGet200Response> historyGet(String id, { int maxChars, int offset }) async
    test('test historyGet', () async {
      // TODO
    });

    // Find (and with `apply`, remove) index entries whose source is gone.
    //
    // When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base's passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, `kept-audio`). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under `ambiguous` and never removed. A dry run unless `apply` is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. 
    //
    //Future<HistoryIndexSweep200Response> historyIndexSweep({ HistoryIndexSweepRequest historyIndexSweepRequest }) async
    test('test historyIndexSweep', () async {
      // TODO
    });

    // Push flattened (lossy) records into the warm index.
    //
    //Future<HistoryIngest200Response> historyIngest(IngestRequest ingestRequest) async
    test('test historyIngest', () async {
      // TODO
    });

    // Which records are about the same thing, and the named groups they make.
    //
    // The library's links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. `ready: false` until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. 
    //
    //Future<HistoryLinks200Response> historyLinks({ String kind }) async
    test('test historyLinks', () async {
      // TODO
    });

    // A page of the warm index — metadata only, no bodies.
    //
    //Future<HistoryPage> historyList({ int limit, int offset, RecordType type }) async
    test('test historyList', () async {
      // TODO
    });

    // Push whole records; the gateway derives the searchable text itself.
    //
    //Future<PutRecordsResponse> historyPutRecords(PutRecordsRequest putRecordsRequest) async
    test('test historyPutRecords', () async {
      // TODO
    });

    // WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.
    //
    // The lossless tier. A gateway without the SQLite store answers 501.
    //
    //Future<RecordsPage> historyRecords({ int since, String cursor, int limit, String kind, int bytes, int afterRev }) async
    test('test historyRecords', () async {
      // TODO
    });

    // The records about the same thing as one record, then leads.
    //
    // First the records the library's links join it to (`joined: true`, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to `limit`, records that only share its words and may be another matter (`joined: false`). A list a person reads shows the joined ones. 
    //
    //Future<HistoryRelated200Response> historyRelated(String id, { int limit }) async
    test('test historyRelated', () async {
      // TODO
    });

    // A question about the person's own data, researched over the whole store.
    //
    // The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus `attachment`: one block to hand a model, with record ids to cite. Pass `next` back as `previous` to continue the question (\"no, even later\", \"what was it about\"). Open like the other history reads; naming a `model` (to condense long records and check the evidence) runs a model on the caller's behalf and needs the gateway token. 
    //
    //Future<ResearchResponse> historyResearch(ResearchRequest researchRequest) async
    test('test historyResearch', () async {
      // TODO
    });

    // One keyword query over the warm index.
    //
    //Future<SearchResponse> historySearch(SearchRequest searchRequest) async
    test('test historySearch', () async {
      // TODO
    });

    // Several phrasings at once, rank-fused; briefs lead.
    //
    //Future<SmartSearchResponse> historySmartSearch(SmartSearchRequest smartSearchRequest) async
    test('test historySmartSearch', () async {
      // TODO
    });

    // Size and freshness of the warm index (and the lossless tier from 0.10.0).
    //
    //Future<HistoryStatus> historyStatus() async
    test('test historyStatus', () async {
      // TODO
    });

    // Live record changes — `hello` once, then a `records` event per change.
    //
    //Future<String> historyStream() async
    test('test historyStream', () async {
      // TODO
    });

  });
}
