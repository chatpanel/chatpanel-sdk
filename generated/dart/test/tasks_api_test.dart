import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for TasksApi
void main() {
  final instance = Chatpanel().getTasksApi();

  group(TasksApi, () {
    // Answer what a task waits on — one of the choices its need lists.
    //
    // `takeover` takes done, skip or stop; `approve` takes allow, deny or stop; `question` takes reply (with text) or stop. An ask answered elsewhere or expired is a 409. An ask nobody answers within 30 minutes pauses the task — silence approves nothing.  `via: channel` marks an answer relayed from a chat app (Telegram), which is not end-to-end encrypted: it may say no to anything, but `allow` on an approval whose `commit` is always asked (pay, book, delete, signin, account, publish) or unknown is a 400 — that yes is given only in ChatPanel itself. Since 0.189.0. 
    //
    //Future<InlineObject2> tasksAnswer(String taskId, TasksAnswerRequest tasksAnswerRequest) async
    test('test tasksAnswer', () async {
      // TODO
    });

    // Start a task — a goal the agent carries out on its own, in a browser of its own.
    //
    // Queued at once and picked up by the gateway's task host, which runs it with every window closed and resumes it after a restart. The model is the one named here, else the gateway's `tasks.model`. A payment, a booking or sending the person's details waits for their Allow; a sign-in or a bot check shows the browser window and waits for I'm done. 
    //
    //Future<InlineObject2> tasksCreate(TaskCreate taskCreate) async
    test('test tasksCreate', () async {
      // TODO
    });

    // Remove a finished task; a live one is refused — stop it first.
    //
    //Future<PrefsDelete200Response> tasksDelete(String taskId) async
    test('test tasksDelete', () async {
      // TODO
    });

    // Follow one task live — the whole record now, then again on every move.
    //
    //Future<String> tasksFollow(String taskId) async
    test('test tasksFollow', () async {
      // TODO
    });

    // Follow up an ended task in the same task — it runs again with these words.
    //
    // A done, failed or stopped task is reopened (events agent-task.js v6): the exchange it ended on moves to `turns`, `ask` holds the new words, and it runs on its own approvals with a fresh step and time budget, its model reading the earlier turns as the conversation. A task still running, waiting or paused answers 409 — steer, answer or resume it instead. A gateway from before this route answers 404 `no such task route`. 
    //
    //Future<InlineObject2> tasksFollowUp(String taskId, TasksFollowUpRequest tasksFollowUpRequest) async
    test('test tasksFollowUp', () async {
      // TODO
    });

    // One task — the whole record — goal, step log, what it waits on, its result — and its list row.
    //
    //Future<TasksGet200Response> tasksGet(String taskId) async
    test('test tasksGet', () async {
      // TODO
    });

    // Agent tasks, newest first, as list rows — no goal, no log.
    //
    //Future<TasksList200Response> tasksList({ int limit }) async
    test('test tasksList', () async {
      // TODO
    });

    // Open the tasks' own browser on this screen, to sign in to sites.
    //
    // Starts the gateway's separate Chrome profile SHOWN (not headless) on `url`, or a blank page, so the person signs in to the sites tasks will use; the cookies stay in that profile. No task is needed. A running task's tab is kept and reopened where it was. Local only: it acts on this computer's screen. `url` must be an http(s) address, as a task's own browser_open. 
    //
    //Future<TasksOpenBrowser200Response> tasksOpenBrowser({ TasksOpenBrowserRequest tasksOpenBrowserRequest }) async
    test('test tasksOpenBrowser', () async {
      // TODO
    });

    // Let a paused task go on, optionally with more budget.
    //
    //Future<InlineObject2> tasksResume(String taskId, TasksResumeRequest tasksResumeRequest) async
    test('test tasksResume', () async {
      // TODO
    });

    // Watch — a picture of the task's browser tab now.
    //
    //Future<Uint8List> tasksScreen(String taskId) async
    test('test tasksScreen', () async {
      // TODO
    });

    // Change who says yes to the task's commits — ask, auto or never — read at its next commit.
    //
    //Future<InlineObject2> tasksSetApprovals(String taskId, TasksSetApprovalsRequest tasksSetApprovalsRequest) async
    test('test tasksSetApprovals', () async {
      // TODO
    });

    // Show a task's browser window on this computer — never from another device.
    //
    //Future<InlineObject2> tasksShow(TasksShowRequest tasksShowRequest) async
    test('test tasksShow', () async {
      // TODO
    });

    // Tell a task something while it runs; it reads it at its next step.
    //
    //Future<InlineObject2> tasksSteer(String taskId, TasksSteerRequest tasksSteerRequest) async
    test('test tasksSteer', () async {
      // TODO
    });

    // Stop a task, in any state that is not already final.
    //
    //Future<InlineObject2> tasksStop(String taskId) async
    test('test tasksStop', () async {
      // TODO
    });

    // Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.
    //
    //Future<String> tasksStream() async
    test('test tasksStream', () async {
      // TODO
    });

  });
}
