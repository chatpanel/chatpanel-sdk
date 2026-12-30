"""High-level ergonomic multi-agent orchestration helpers over the generated ``teams`` API."""

from __future__ import annotations

from typing import Any, Callable, Dict, Iterator, List, Optional

from ._runtime import SseFrame


def normalize_board_event(frame: SseFrame[Any]) -> Optional[Dict[str, Any]]:
    """Normalize a raw gateway SSE run-event frame into a high-level BoardEvent dict."""
    data = frame.data
    if not isinstance(data, dict):
        return None
    event_type = str(data.get("type") or frame.event or "raw")
    payload = data.get("payload") if isinstance(data.get("payload"), dict) else data
    seq = data.get("seq")
    at = data.get("at")

    if event_type == "hello":
        return {"type": "hello", "event_type": event_type, "seq": seq, "at": at, "payload": payload, "raw": data}
    if event_type == "plan.ready":
        return {"type": "plan", "event_type": event_type, "seq": seq, "at": at, "payload": payload, "raw": data}
    if event_type.startswith("task."):
        return {"type": "task", "event_type": event_type, "seq": seq, "at": at, "payload": payload, "raw": data}
    if event_type == "board.post":
        post = payload.get("post") if isinstance(payload.get("post"), dict) else {}
        if post.get("kind") == "question":
            ask = post.get("ask") if isinstance(post.get("ask"), dict) else {}
            opts = [str(o) for o in ask.get("options", [])] if isinstance(ask.get("options"), list) else []
            return {
                "type": "ask",
                "seq": seq,
                "at": at,
                "thread_id": str(post.get("threadId") or ""),
                "post_id": str(post["id"]) if post.get("id") else None,
                "by": str(post.get("by") or "agent"),
                "question": str(post.get("text") or ""),
                "options": opts,
                "raw": data,
            }
        return {"type": "post", "seq": seq, "at": at, "thread_id": str(post.get("threadId") or ""), "post": post, "raw": data}
    if event_type == "run.done":
        return {
            "type": "done",
            "seq": seq,
            "at": at,
            "status": str(payload.get("status") or "completed"),
            "proposal": payload.get("proposal") if isinstance(payload.get("proposal"), dict) else None,
            "raw": data,
        }
    return {"type": "raw", "event_type": event_type, "seq": seq, "at": at, "payload": payload, "raw": data}


class BoardRun:
    """A live handle to a multi-agent Message Board run on the ChatPanel gateway."""

    def __init__(self, teams: Any, run_id: str) -> None:
        self._teams = teams
        self.id = str(run_id)

    def __repr__(self) -> str:
        return f"BoardRun({self.id!r})"

    def get(self, *, events: Optional[str] = None, **kwargs: Any) -> Dict[str, Any]:
        query = {"events": events} if events is not None else None
        return self._teams.get_run(self.id, query, **kwargs)

    def view(self, **kwargs: Any) -> Dict[str, Any]:
        """Return the pre-folded UI view model (plan, cited Final Answer, waiting asks, feed)."""
        res = self._teams.view(self.id, **kwargs)
        return res["view"]

    def context(
        self,
        *,
        scope: str = "board",
        thread_id: Optional[str] = None,
        max_chars: Optional[int] = None,
        **kwargs: Any,
    ) -> Dict[str, Any]:
        """Return a structured markdown context document of this Board (or a single thread) for chat."""
        query: Dict[str, Any] = {"scope": scope}
        if thread_id:
            query["threadId"] = thread_id
        if max_chars is not None:
            query["max"] = max_chars
        res = self._teams.context(self.id, query, **kwargs)
        return res["context"]

    def open_thread(
        self,
        *,
        title: str = "",
        text: str = "",
        kind: Optional[str] = None,
        by: Optional[str] = None,
        refs: Optional[List[str]] = None,
        **kwargs: Any,
    ) -> Dict[str, Any]:
        body: Dict[str, Any] = {}
        if title:
            body["title"] = title
        if text:
            body["text"] = text
        if kind:
            body["kind"] = kind
        if by:
            body["by"] = by
        if refs is not None:
            body["refs"] = refs
        return self._teams.open_thread(self.id, body, **kwargs)

    def post(
        self,
        thread_id: str,
        text: str,
        *,
        kind: Optional[str] = None,
        reply_to: Optional[str] = None,
        by: Optional[str] = None,
        **kwargs: Any,
    ) -> Dict[str, Any]:
        body: Dict[str, Any] = {"threadId": thread_id, "text": text}
        if kind:
            body["kind"] = kind
        if reply_to:
            body["replyTo"] = reply_to
        if by:
            body["by"] = by
        return self._teams.post(self.id, body, **kwargs)

    def reply(
        self,
        thread_id: str,
        text: str,
        *,
        reply_to: Optional[str] = None,
        by: Optional[str] = None,
        post_user_message: bool = True,
        **kwargs: Any,
    ) -> Dict[str, Any]:
        """Post a follow-up in a thread and wake an agent server-side to research and reply."""
        body: Dict[str, Any] = {"text": text, "postUserMessage": post_user_message}
        if reply_to:
            body["replyTo"] = reply_to
        if by:
            body["by"] = by
        return self._teams.reply(self.id, thread_id, body, **kwargs)

    def answer(self, thread_id: str, text: str, *, by: Optional[str] = None, **kwargs: Any) -> Dict[str, Any]:
        body: Dict[str, Any] = {"threadId": thread_id, "text": text}
        if by:
            body["by"] = by
        return self._teams.answer(self.id, body, **kwargs)

    def decide(self, post_id: str, status: str, *, by: Optional[str] = None, **kwargs: Any) -> Dict[str, Any]:
        body: Dict[str, Any] = {"postId": post_id, "status": status}
        if by:
            body["by"] = by
        return self._teams.decide(self.id, body, **kwargs)

    def handoff(self, task_id: str, model: str, *, reason: Optional[str] = None, by: Optional[str] = None, **kwargs: Any) -> Dict[str, Any]:
        body: Dict[str, Any] = {"taskId": task_id, "model": model}
        if reason:
            body["reason"] = reason
        if by:
            body["by"] = by
        return self._teams.handoff(self.id, body, **kwargs)

    def resume(self, *, client: Optional[str] = None, **kwargs: Any) -> Dict[str, Any]:
        body = {"client": client} if client else {}
        return self._teams.resume(self.id, body, **kwargs)

    def fork(
        self,
        request: str,
        *,
        team_name: Optional[str] = None,
        carry_findings: bool = True,
        client: Optional[str] = None,
        **kwargs: Any,
    ) -> "BoardRun":
        """Fork this Board with a refined direction and return a new ``BoardRun`` handle."""
        body: Dict[str, Any] = {"request": request, "carryFindings": carry_findings}
        if team_name:
            body["teamName"] = team_name
        if client:
            body["client"] = client
        res = self._teams.fork(self.id, body, **kwargs)
        return BoardRun(self._teams, res["runId"])

    def export(self, *, format: str = "markdown", **kwargs: Any) -> Dict[str, Any]:
        """Export this Board as a standalone Markdown report or JSON bundle."""
        return self._teams.export(self.id, {"format": format}, **kwargs)

    def stop(self, **kwargs: Any) -> Dict[str, Any]:
        return self._teams.stop_run(self.id, **kwargs)

    def delete(self, **kwargs: Any) -> Dict[str, Any]:
        return self._teams.delete_run(self.id, **kwargs)

    def watch(self, *, after: Optional[int] = None, **kwargs: Any) -> Iterator[Dict[str, Any]]:
        query = {"after": after} if after is not None else None
        for frame in self._teams.run_events(self.id, query, **kwargs):
            ev = normalize_board_event(frame)
            if ev is not None:
                yield ev

    def wait_until_done(
        self,
        *,
        on_ask: Optional[Callable[[Dict[str, Any]], Optional[str]]] = None,
        on_event: Optional[Callable[[Dict[str, Any]], None]] = None,
        after: Optional[int] = None,
    ) -> Dict[str, Any]:
        """Watch the run until ``run.done``, answering asks via ``on_ask``, and return ``view()``."""
        for ev in self.watch(after=after):
            if on_event is not None:
                on_event(ev)
            if ev["type"] == "hello":
                run = ev["payload"].get("run") if isinstance(ev["payload"], dict) else None
                st = str(run.get("status") or "") if isinstance(run, dict) else ""
                if st in ("completed", "failed", "stopped", "over-budget", "partial"):
                    break
            if ev["type"] == "ask" and on_ask is not None and ev.get("thread_id"):
                ans = on_ask(ev)
                if isinstance(ans, str) and ans.strip():
                    self.answer(ev["thread_id"], ans.strip())
            if ev["type"] == "done":
                break
        return self.view()
