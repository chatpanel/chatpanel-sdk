import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for TeamsApi
void main() {
  final instance = Chatpanel().getTeamsApi();

  group(TeamsApi, () {
    // A person answers an ask on the board.
    //
    //Future<InlineObject3> teamsAnswer(String runId, TeamsAnswerRequest teamsAnswerRequest) async
    test('test teamsAnswer', () async {
      // TODO
    });

    // The running client appends events.
    //
    //Future<InlineObject3> teamsAppendRunEvents(String runId, TeamsAppendRunEventsRequest teamsAppendRunEventsRequest) async
    test('test teamsAppendRunEvents', () async {
      // TODO
    });

    // What a client needs to resume a run whose client went away.
    //
    //Future<TeamsCheckpoint200Response> teamsCheckpoint(String runId) async
    test('test teamsCheckpoint', () async {
      // TODO
    });

    // A client takes a stopped or stale run over.
    //
    //Future<InlineObject3> teamsClaim(String runId, TeamsClaimRequest teamsClaimRequest) async
    test('test teamsClaim', () async {
      // TODO
    });

    // Open a run record.
    //
    //Future<InlineObject3> teamsCreateRun(TeamRunCreate teamRunCreate) async
    test('test teamsCreateRun', () async {
      // TODO
    });

    // Approve or reject a post.
    //
    //Future<InlineObject3> teamsDecide(String runId, TeamsDecideRequest teamsDecideRequest) async
    test('test teamsDecide', () async {
      // TODO
    });

    // Remove a run; a live one is stopped first.
    //
    //Future<PrefsDelete200Response> teamsDeleteRun(String runId) async
    test('test teamsDeleteRun', () async {
      // TODO
    });

    // One run, optionally with its events.
    //
    //Future<InlineObject3> teamsGetRun(String runId, { bool events }) async
    test('test teamsGetRun', () async {
      // TODO
    });

    // Continue a task on another model.
    //
    //Future<InlineObject3> teamsHandoff(String runId, TeamsHandoffRequest teamsHandoffRequest) async
    test('test teamsHandoff', () async {
      // TODO
    });

    // The board — recent runs, newest first.
    //
    //Future<TeamsListRuns200Response> teamsListRuns({ int limit, String team }) async
    test('test teamsListRuns', () async {
      // TODO
    });

    // Post a note to a thread.
    //
    //Future<InlineObject3> teamsPost(String runId, TeamsPostRequest teamsPostRequest) async
    test('test teamsPost', () async {
      // TODO
    });

    // A person removes a thread from the board.
    //
    //Future<InlineObject3> teamsRemoveThread(String runId, String threadId) async
    test('test teamsRemoveThread', () async {
      // TODO
    });

    // Tail a run — the record first, replay from `after`, then live.
    //
    //Future<String> teamsRunEvents(String runId, { int after }) async
    test('test teamsRunEvents', () async {
      // TODO
    });

    // Ask the running client to stop.
    //
    //Future<InlineObject3> teamsStopRun(String runId) async
    test('test teamsStopRun', () async {
      // TODO
    });

    // Run changes, pushed — `hello` once, then a `run` notice whenever a run is created, moves or is removed.
    //
    // A Runs or Board view listens here and re-reads a run (`GET /v1/teams/runs/{runId}`) or the list only when a notice names one, instead of polling. Facts only — a task's streamed text never produces a notice. Staleness is judged by the clock, not by an event, so a view keeps a slow re-read beside the stream. 
    //
    //Future<String> teamsStream() async
    test('test teamsStream', () async {
      // TODO
    });

  });
}
