"""Tests for high-level BoardRun & teams.launch orchestration helpers."""

from __future__ import annotations

import unittest

from chatpanel import ChatPanel
from tests.scripted_gateway import ScriptedGateway, json_reply


class TestOrchestrate(unittest.TestCase):
    def test_launch_watch_answer_context_and_reply(self) -> None:
        def sse_events(h, _call) -> None:
            h.send_sse([
                'data: {"seq":-1,"type":"hello","payload":{"run":{"id":"run_py1","status":"running"}}}\n\n',
                'data: {"seq":1,"type":"board.post","payload":{"post":{"id":"q1","threadId":"th_ask","by":"researcher","kind":"question","text":"Budget?","ask":{"options":["$50"]}}}}\n\n',
                'data: {"seq":2,"type":"run.done","payload":{"status":"completed"}}\n\n',
            ])

        routes = {
            "POST /v1/teams/runs/start": json_reply(200, {"ok": True, "runId": "run_py1", "run": {"id": "run_py1"}}),
            "GET /v1/teams/runs/run_py1/events": sse_events,
            "POST /v1/teams/runs/run_py1/answer": json_reply(200, {"ok": True, "run": {"id": "run_py1"}}),
            "GET /v1/teams/runs/run_py1/view": json_reply(200, {
                "ok": True,
                "view": {"id": "run_py1", "status": "completed", "finalAnswer": {"threadId": "th_ans", "citations": [{"n": 1, "url": "https://example.com"}]}},
            }),
            "GET /v1/teams/runs/run_py1/context": json_reply(200, {
                "ok": True,
                "context": {"title": "Board: Test", "text": "# Board", "chars": 7, "scope": "board"},
            }),
            "POST /v1/teams/runs/run_py1/threads/th_ans/reply": json_reply(200, {
                "ok": True, "run": {"id": "run_py1"}, "reply": "PCM pad works best.", "by": "researcher",
            }),
            "POST /v1/teams/runs/run_py1/fork": json_reply(200, {"ok": True, "runId": "run_py2", "parentRunId": "run_py1"}),
            "GET /v1/teams/runs/run_py1/export": json_reply(200, {"ok": True, "format": "markdown", "filename": "run_py1.md", "markdown": "# Report\n"}),
        }

        with ScriptedGateway(routes, version="0.277.0") as gw:
            cp = ChatPanel(base_url=gw.url, token="tok_py")
            run = cp.teams.launch({"goal": "Find passive cooling"})
            self.assertEqual(run.id, "run_py1")

            seen = []
            view = run.wait_until_done(
                on_event=lambda ev: seen.append(ev["type"]),
                on_ask=lambda ask: "$50" if ask["question"] == "Budget?" else None,
            )
            self.assertEqual(seen, ["hello", "ask", "done"])
            self.assertEqual(view["status"], "completed")

            ans_calls = [c for c in gw.calls if c["path"] == "/v1/teams/runs/run_py1/answer"]
            self.assertEqual(ans_calls[0]["body"], {"threadId": "th_ask", "text": "$50"})

            ctx = run.context(scope="board")
            self.assertEqual(ctx["title"], "Board: Test")

            rep = run.reply("th_ans", "Passive conduction only?")
            self.assertEqual(rep["by"], "researcher")
            self.assertIn("PCM pad", rep["reply"])

            forked = run.fork("Compare aluminum vs PCM")
            self.assertEqual(forked.id, "run_py2")

            exp = run.export(format="markdown")
            self.assertEqual(exp["filename"], "run_py1.md")


if __name__ == "__main__":
    unittest.main()
