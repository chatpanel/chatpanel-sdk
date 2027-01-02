# GENERATED FROM openapi/chatpanel-gateway.yaml BY tools/gen-core.mjs — DO NOT EDIT. Edit the spec, run `npm run gen:core`.
from typing import Any, Dict, Iterator, Optional

from . import _types_generated as T
from ._runtime import Operation, Runtime, SseFrame

OPERATIONS: Dict[str, Operation] = {
    "gateway.health": Operation(id="gateway.health", method="GET", path="/health", auth="open", since=None, stream=None, path_params=(), query_params=()),
    "gateway.whoami": Operation(id="gateway.whoami", method="POST", path="/whoami", auth="open", since="0.9.0", stream=None, path_params=(), query_params=()),
    "gateway.policy": Operation(id="gateway.policy", method="GET", path="/v1/policy", auth="open", since="0.274.0", stream=None, path_params=(), query_params=()),
    "gateway.pairCode": Operation(id="gateway.pairCode", method="POST", path="/pair/code", auth="token", since="0.9.0", stream=None, path_params=(), query_params=()),
    "gateway.pair": Operation(id="gateway.pair", method="POST", path="/pair", auth="open", since="0.9.0", stream=None, path_params=(), query_params=()),
    "gateway.audit": Operation(id="gateway.audit", method="GET", path="/audit", auth="token", since=None, stream=None, path_params=(), query_params=()),
    "models.list": Operation(id="models.list", method="GET", path="/v1/models", auth="open", since=None, stream=None, path_params=(), query_params=()),
    "chat.completions": Operation(id="chat.completions", method="POST", path="/v1/chat/completions", auth="open", since=None, stream="sse-when-stream", path_params=(), query_params=()),
    "redaction.preview": Operation(id="redaction.preview", method="POST", path="/redact", auth="open", since="0.6.62", stream=None, path_params=(), query_params=()),
    "history.search": Operation(id="history.search", method="POST", path="/v1/history/search", auth="open", since=None, stream=None, path_params=(), query_params=()),
    "history.smartSearch": Operation(id="history.smartSearch", method="POST", path="/v1/history/smart-search", auth="open", since=None, stream=None, path_params=(), query_params=()),
    "history.research": Operation(id="history.research", method="POST", path="/v1/research", auth="open", since="0.58.0", stream=None, path_params=(), query_params=()),
    "history.related": Operation(id="history.related", method="GET", path="/v1/history/related", auth="open", since=None, stream=None, path_params=(), query_params=("id", "limit",)),
    "history.links": Operation(id="history.links", method="GET", path="/v1/history/links", auth="open", since="0.246.0", stream=None, path_params=(), query_params=("kind",)),
    "history.facets": Operation(id="history.facets", method="GET", path="/v1/history/facets", auth="open", since="0.237.0", stream=None, path_params=(), query_params=("id",)),
    "history.status": Operation(id="history.status", method="GET", path="/v1/history/status", auth="open", since=None, stream=None, path_params=(), query_params=()),
    "history.list": Operation(id="history.list", method="GET", path="/v1/history/list", auth="open", since=None, stream=None, path_params=(), query_params=("limit", "offset", "type",)),
    "history.get": Operation(id="history.get", method="GET", path="/v1/history/get", auth="open", since=None, stream=None, path_params=(), query_params=("id", "maxChars", "offset",)),
    "history.records": Operation(id="history.records", method="GET", path="/v1/history/records", auth="open", since="0.10.0", stream=None, path_params=(), query_params=("since", "cursor", "limit", "kind", "bytes", "after_rev",)),
    "history.putRecords": Operation(id="history.putRecords", method="PUT", path="/v1/history/records", auth="token", since="0.10.0", stream=None, path_params=(), query_params=()),
    "history.stream": Operation(id="history.stream", method="GET", path="/v1/history/stream", auth="open", since="0.11.0", stream="sse", path_params=(), query_params=()),
    "events.since": Operation(id="events.since", method="GET", path="/v1/events", auth="token", since="0.24.0", stream=None, path_params=(), query_params=("cursor", "limit", "host",)),
    "events.push": Operation(id="events.push", method="POST", path="/v1/events", auth="token", since="0.24.0", stream=None, path_params=(), query_params=()),
    "events.delete": Operation(id="events.delete", method="DELETE", path="/v1/events", auth="token", since="0.105.0", stream=None, path_params=(), query_params=("host", "all", "force",)),
    "events.cursor": Operation(id="events.cursor", method="GET", path="/v1/events/cursor", auth="token", since="0.24.0", stream=None, path_params=(), query_params=()),
    "events.stats": Operation(id="events.stats", method="GET", path="/v1/events/stats", auth="token", since="0.25.1", stream=None, path_params=(), query_params=()),
    "events.stream": Operation(id="events.stream", method="GET", path="/v1/events/stream", auth="token", since="0.24.0", stream="sse", path_params=(), query_params=("cursor",)),
    "history.ingest": Operation(id="history.ingest", method="POST", path="/v1/history/ingest", auth="token", since=None, stream=None, path_params=(), query_params=()),
    "history.indexSweep": Operation(id="history.indexSweep", method="POST", path="/v1/index/sweep", auth="token", since="0.235.0", stream=None, path_params=(), query_params=()),
    "memory.list": Operation(id="memory.list", method="GET", path="/v1/memory/list", auth="open", since=None, stream=None, path_params=(), query_params=()),
    "memory.recall": Operation(id="memory.recall", method="POST", path="/v1/memory/recall", auth="open", since=None, stream=None, path_params=(), query_params=()),
    "memory.remember": Operation(id="memory.remember", method="POST", path="/v1/memory/remember", auth="token", since=None, stream=None, path_params=(), query_params=()),
    "threads.send": Operation(id="threads.send", method="POST", path="/v1/threads/send", auth="token", since="0.69.0", stream=None, path_params=(), query_params=()),
    "memory.forget": Operation(id="memory.forget", method="POST", path="/v1/memory/forget", auth="token", since=None, stream=None, path_params=(), query_params=()),
    "memory.sync": Operation(id="memory.sync", method="POST", path="/v1/memory/sync", auth="token", since=None, stream=None, path_params=(), query_params=()),
    "prefs.get": Operation(id="prefs.get", method="GET", path="/v1/prefs", auth="open", since="0.6.77", stream=None, path_params=(), query_params=("section", "stamps",)),
    "prefs.put": Operation(id="prefs.put", method="POST", path="/v1/prefs", auth="open", since="0.6.77", stream=None, path_params=(), query_params=()),
    "prefs.delete": Operation(id="prefs.delete", method="DELETE", path="/v1/prefs", auth="open", since="0.6.77", stream=None, path_params=(), query_params=("section",)),
    "prefs.exportSettings": Operation(id="prefs.exportSettings", method="GET", path="/v1/settings/export", auth="token", since="0.231.0", stream=None, path_params=(), query_params=()),
    "prefs.importSettings": Operation(id="prefs.importSettings", method="POST", path="/v1/settings/import", auth="token", since="0.231.0", stream=None, path_params=(), query_params=()),
    "prefs.events": Operation(id="prefs.events", method="GET", path="/v1/prefs/events", auth="open", since="0.6.77", stream="sse", path_params=(), query_params=()),
    "tasks.list": Operation(id="tasks.list", method="GET", path="/v1/tasks", auth="token", since="0.187.0", stream=None, path_params=(), query_params=("limit",)),
    "tasks.create": Operation(id="tasks.create", method="POST", path="/v1/tasks", auth="token", since="0.187.0", stream=None, path_params=(), query_params=()),
    "routines.list": Operation(id="routines.list", method="GET", path="/v1/routines", auth="token", since="0.190.0", stream=None, path_params=(), query_params=()),
    "routines.create": Operation(id="routines.create", method="POST", path="/v1/routines", auth="token", since="0.190.0", stream=None, path_params=(), query_params=()),
    "routines.get": Operation(id="routines.get", method="GET", path="/v1/routines/{routineId}", auth="token", since="0.190.0", stream=None, path_params=("routineId",), query_params=()),
    "routines.update": Operation(id="routines.update", method="POST", path="/v1/routines/{routineId}", auth="token", since="0.190.0", stream=None, path_params=("routineId",), query_params=()),
    "routines.delete": Operation(id="routines.delete", method="DELETE", path="/v1/routines/{routineId}", auth="token", since="0.190.0", stream=None, path_params=("routineId",), query_params=()),
    "routines.run": Operation(id="routines.run", method="POST", path="/v1/routines/{routineId}/run", auth="token", since="0.190.0", stream=None, path_params=("routineId",), query_params=()),
    "tasks.stream": Operation(id="tasks.stream", method="GET", path="/v1/tasks/stream", auth="token", since="0.187.0", stream="sse", path_params=(), query_params=()),
    "tasks.show": Operation(id="tasks.show", method="POST", path="/v1/tasks/show", auth="token", since="0.187.0", stream=None, path_params=(), query_params=()),
    "tasks.openBrowser": Operation(id="tasks.openBrowser", method="POST", path="/v1/tasks/browser/open", auth="token", since="0.229.0", stream=None, path_params=(), query_params=()),
    "tasks.get": Operation(id="tasks.get", method="GET", path="/v1/tasks/{taskId}", auth="token", since="0.187.0", stream=None, path_params=("taskId",), query_params=()),
    "tasks.delete": Operation(id="tasks.delete", method="DELETE", path="/v1/tasks/{taskId}", auth="token", since="0.187.0", stream=None, path_params=("taskId",), query_params=()),
    "tasks.follow": Operation(id="tasks.follow", method="GET", path="/v1/tasks/{taskId}/events", auth="token", since="0.187.0", stream="sse", path_params=("taskId",), query_params=()),
    "tasks.steer": Operation(id="tasks.steer", method="POST", path="/v1/tasks/{taskId}/steer", auth="token", since="0.187.0", stream=None, path_params=("taskId",), query_params=()),
    "tasks.answer": Operation(id="tasks.answer", method="POST", path="/v1/tasks/{taskId}/answer", auth="token", since="0.187.0", stream=None, path_params=("taskId",), query_params=()),
    "tasks.stop": Operation(id="tasks.stop", method="POST", path="/v1/tasks/{taskId}/stop", auth="token", since="0.187.0", stream=None, path_params=("taskId",), query_params=()),
    "tasks.setApprovals": Operation(id="tasks.setApprovals", method="POST", path="/v1/tasks/{taskId}/approvals", auth="token", since="0.188.0", stream=None, path_params=("taskId",), query_params=()),
    "tasks.resume": Operation(id="tasks.resume", method="POST", path="/v1/tasks/{taskId}/resume", auth="token", since="0.187.0", stream=None, path_params=("taskId",), query_params=()),
    "tasks.followUp": Operation(id="tasks.followUp", method="POST", path="/v1/tasks/{taskId}/follow-up", auth="token", since="0.228.0", stream=None, path_params=("taskId",), query_params=()),
    "gateway.hooks": Operation(id="gateway.hooks", method="GET", path="/v1/hooks", auth="token", since="0.281.0", stream=None, path_params=(), query_params=()),
    "gateway.curatorStatus": Operation(id="gateway.curatorStatus", method="GET", path="/v1/curator/status", auth="token", since="0.281.0", stream=None, path_params=(), query_params=()),
    "gateway.curatorProposed": Operation(id="gateway.curatorProposed", method="GET", path="/v1/curator/proposed", auth="token", since="0.281.0", stream=None, path_params=(), query_params=()),
    "gateway.curatorRun": Operation(id="gateway.curatorRun", method="POST", path="/v1/curator/run", auth="token", since="0.281.0", stream=None, path_params=(), query_params=()),
    "teams.list": Operation(id="teams.list", method="GET", path="/v1/teams", auth="token", since="0.277.0", stream=None, path_params=(), query_params=()),
    "teams.save": Operation(id="teams.save", method="POST", path="/v1/teams", auth="token", since="0.277.0", stream=None, path_params=(), query_params=()),
    "teams.delete": Operation(id="teams.delete", method="DELETE", path="/v1/teams/{teamName}", auth="token", since="0.277.0", stream=None, path_params=("teamName",), query_params=()),
    "teams.listHooks": Operation(id="teams.listHooks", method="GET", path="/v1/teams/hooks", auth="token", since="0.277.0", stream=None, path_params=(), query_params=()),
    "teams.addHook": Operation(id="teams.addHook", method="POST", path="/v1/teams/hooks", auth="token", since="0.277.0", stream=None, path_params=(), query_params=()),
    "teams.deleteHook": Operation(id="teams.deleteHook", method="DELETE", path="/v1/teams/hooks/{hookId}", auth="token", since="0.277.0", stream=None, path_params=("hookId",), query_params=()),
    "teams.compose": Operation(id="teams.compose", method="POST", path="/v1/teams/compose", auth="token", since="0.276.0", stream=None, path_params=(), query_params=()),
    "teams.start": Operation(id="teams.start", method="POST", path="/v1/teams/runs/start", auth="token", since="0.276.0", stream=None, path_params=(), query_params=()),
    "teams.listRuns": Operation(id="teams.listRuns", method="GET", path="/v1/teams/runs", auth="open", since="0.6.78", stream=None, path_params=(), query_params=("limit", "team",)),
    "teams.createRun": Operation(id="teams.createRun", method="POST", path="/v1/teams/runs", auth="open", since="0.6.78", stream=None, path_params=(), query_params=()),
    "teams.stream": Operation(id="teams.stream", method="GET", path="/v1/teams/stream", auth="token", since="0.55.0", stream="sse", path_params=(), query_params=()),
    "teams.getRun": Operation(id="teams.getRun", method="GET", path="/v1/teams/runs/{runId}", auth="open", since="0.6.78", stream=None, path_params=("runId",), query_params=("events",)),
    "teams.deleteRun": Operation(id="teams.deleteRun", method="DELETE", path="/v1/teams/runs/{runId}", auth="open", since="0.6.110", stream=None, path_params=("runId",), query_params=()),
    "teams.runEvents": Operation(id="teams.runEvents", method="GET", path="/v1/teams/runs/{runId}/events", auth="open", since="0.6.78", stream="sse", path_params=("runId",), query_params=("after",)),
    "teams.appendRunEvents": Operation(id="teams.appendRunEvents", method="POST", path="/v1/teams/runs/{runId}/events", auth="open", since="0.6.78", stream=None, path_params=("runId",), query_params=()),
    "teams.stopRun": Operation(id="teams.stopRun", method="POST", path="/v1/teams/runs/{runId}/stop", auth="open", since="0.6.78", stream=None, path_params=("runId",), query_params=()),
    "teams.answer": Operation(id="teams.answer", method="POST", path="/v1/teams/runs/{runId}/answer", auth="open", since="0.6.81", stream=None, path_params=("runId",), query_params=()),
    "teams.decide": Operation(id="teams.decide", method="POST", path="/v1/teams/runs/{runId}/decide", auth="open", since="0.6.81", stream=None, path_params=("runId",), query_params=()),
    "teams.post": Operation(id="teams.post", method="POST", path="/v1/teams/runs/{runId}/post", auth="open", since="0.6.81", stream=None, path_params=("runId",), query_params=()),
    "teams.openThread": Operation(id="teams.openThread", method="POST", path="/v1/teams/runs/{runId}/threads", auth="token", since="0.275.0", stream=None, path_params=("runId",), query_params=()),
    "teams.reply": Operation(id="teams.reply", method="POST", path="/v1/teams/runs/{runId}/threads/{threadId}/reply", auth="token", since="0.276.0", stream=None, path_params=("runId", "threadId",), query_params=()),
    "teams.removeThread": Operation(id="teams.removeThread", method="DELETE", path="/v1/teams/runs/{runId}/threads/{threadId}", auth="open", since="0.6.106", stream=None, path_params=("runId", "threadId",), query_params=()),
    "teams.handoff": Operation(id="teams.handoff", method="POST", path="/v1/teams/runs/{runId}/handoff", auth="open", since="0.6.85", stream=None, path_params=("runId",), query_params=()),
    "teams.checkpoint": Operation(id="teams.checkpoint", method="GET", path="/v1/teams/runs/{runId}/checkpoint", auth="open", since="0.6.85", stream=None, path_params=("runId",), query_params=()),
    "teams.claim": Operation(id="teams.claim", method="POST", path="/v1/teams/runs/{runId}/claim", auth="open", since="0.6.85", stream=None, path_params=("runId",), query_params=()),
    "teams.lease": Operation(id="teams.lease", method="POST", path="/v1/teams/runs/{runId}/lease", auth="token", since="0.275.0", stream=None, path_params=("runId",), query_params=()),
    "teams.wake": Operation(id="teams.wake", method="POST", path="/v1/teams/runs/{runId}/wake", auth="token", since="0.275.0", stream=None, path_params=("runId",), query_params=()),
    "teams.resume": Operation(id="teams.resume", method="POST", path="/v1/teams/runs/{runId}/resume", auth="token", since="0.276.0", stream=None, path_params=("runId",), query_params=()),
    "teams.context": Operation(id="teams.context", method="GET", path="/v1/teams/runs/{runId}/context", auth="token", since="0.276.0", stream=None, path_params=("runId",), query_params=("scope", "threadId", "max",)),
    "teams.view": Operation(id="teams.view", method="GET", path="/v1/teams/runs/{runId}/view", auth="token", since="0.276.0", stream=None, path_params=("runId",), query_params=()),
    "teams.fork": Operation(id="teams.fork", method="POST", path="/v1/teams/runs/{runId}/fork", auth="token", since="0.277.0", stream=None, path_params=("runId",), query_params=()),
    "teams.export": Operation(id="teams.export", method="GET", path="/v1/teams/runs/{runId}/export", auth="token", since="0.277.0", stream=None, path_params=("runId",), query_params=("format",)),
    "projects.start": Operation(id="projects.start", method="POST", path="/v1/projects/start", auth="token", since="0.277.0", stream=None, path_params=(), query_params=()),
    "projects.list": Operation(id="projects.list", method="GET", path="/v1/projects", auth="open", since="0.6.90", stream=None, path_params=(), query_params=("limit", "status",)),
    "projects.create": Operation(id="projects.create", method="POST", path="/v1/projects", auth="open", since="0.6.90", stream=None, path_params=(), query_params=()),
    "projects.jobBoard": Operation(id="projects.jobBoard", method="GET", path="/v1/projects/jobs", auth="open", since="0.6.90", stream=None, path_params=(), query_params=()),
    "projects.get": Operation(id="projects.get", method="GET", path="/v1/projects/{projectId}", auth="open", since="0.6.90", stream=None, path_params=("projectId",), query_params=("events",)),
    "projects.delete": Operation(id="projects.delete", method="DELETE", path="/v1/projects/{projectId}", auth="open", since="0.6.90", stream=None, path_params=("projectId",), query_params=()),
    "projects.events": Operation(id="projects.events", method="GET", path="/v1/projects/{projectId}/events", auth="open", since="0.6.90", stream="sse", path_params=("projectId",), query_params=("after",)),
    "projects.appendEvents": Operation(id="projects.appendEvents", method="POST", path="/v1/projects/{projectId}/events", auth="open", since="0.6.90", stream=None, path_params=("projectId",), query_params=()),
    "projects.postJob": Operation(id="projects.postJob", method="POST", path="/v1/projects/{projectId}/jobs", auth="open", since="0.6.90", stream=None, path_params=("projectId",), query_params=()),
    "projects.patchJob": Operation(id="projects.patchJob", method="POST", path="/v1/projects/{projectId}/jobs/{jobId}", auth="open", since="0.6.90", stream=None, path_params=("projectId", "jobId",), query_params=()),
    "projects.applications": Operation(id="projects.applications", method="GET", path="/v1/projects/{projectId}/jobs/{jobId}/applications", auth="open", since="0.6.90", stream=None, path_params=("projectId", "jobId",), query_params=("reach", "chatModel",)),
    "projects.recruit": Operation(id="projects.recruit", method="POST", path="/v1/projects/{projectId}/jobs/{jobId}/recruit", auth="open", since="0.6.90", stream=None, path_params=("projectId", "jobId",), query_params=()),
    "agents.list": Operation(id="agents.list", method="GET", path="/v1/agents", auth="token", since="0.277.0", stream=None, path_params=(), query_params=()),
    "agents.save": Operation(id="agents.save", method="POST", path="/v1/agents", auth="token", since="0.277.0", stream=None, path_params=(), query_params=()),
    "agents.delete": Operation(id="agents.delete", method="DELETE", path="/v1/agents/{agentId}", auth="token", since="0.277.0", stream=None, path_params=("agentId",), query_params=()),
    "agents.scorecards": Operation(id="agents.scorecards", method="GET", path="/v1/agents/scorecards", auth="open", since="0.6.87", stream=None, path_params=(), query_params=()),
    "agents.scorecard": Operation(id="agents.scorecard", method="GET", path="/v1/agents/{agentId}/scorecard", auth="open", since="0.6.87", stream=None, path_params=("agentId",), query_params=()),
    "agents.rate": Operation(id="agents.rate", method="POST", path="/v1/agents/{agentId}/scorecard", auth="open", since="0.6.87", stream=None, path_params=("agentId",), query_params=()),
    "capabilities.list": Operation(id="capabilities.list", method="GET", path="/v1/capabilities", auth="open", since="0.13.0", stream=None, path_params=(), query_params=()),
    "runtime.status": Operation(id="runtime.status", method="GET", path="/v1/runtime", auth="open", since="0.19.0", stream=None, path_params=(), query_params=()),
    "runtime.recipe": Operation(id="runtime.recipe", method="GET", path="/v1/runtime/recipe", auth="token", since="0.122.0", stream=None, path_params=(), query_params=("service", "model",)),
    "runtime.plan": Operation(id="runtime.plan", method="GET", path="/v1/runtime/plan", auth="open", since="0.74.0", stream=None, path_params=(), query_params=("service", "model", "ctx", "need_mb",)),
    "runtime.engine": Operation(id="runtime.engine", method="POST", path="/v1/runtime/engines/{name}", auth="token", since="0.19.0", stream=None, path_params=("name",), query_params=()),
    "runtime.plugins": Operation(id="runtime.plugins", method="GET", path="/v1/runtime/plugins", auth="token", since="0.166.0", stream=None, path_params=(), query_params=()),
    "runtime.addPlugin": Operation(id="runtime.addPlugin", method="POST", path="/v1/runtime/plugins", auth="token", since="0.166.0", stream=None, path_params=(), query_params=()),
    "runtime.removePlugin": Operation(id="runtime.removePlugin", method="DELETE", path="/v1/runtime/plugins/{id}", auth="token", since="0.166.0", stream=None, path_params=("id",), query_params=()),
    "runtime.service": Operation(id="runtime.service", method="POST", path="/v1/runtime/services/{id}", auth="token", since="0.19.0", stream=None, path_params=("id",), query_params=()),
    "capabilities.detect": Operation(id="capabilities.detect", method="POST", path="/v1/detect", auth="open", since="0.13.0", stream=None, path_params=(), query_params=()),
    "capabilities.dictationEditStatus": Operation(id="capabilities.dictationEditStatus", method="GET", path="/v1/dictation/edit", auth="open", since="0.173.5", stream=None, path_params=(), query_params=()),
    "capabilities.dictationEdit": Operation(id="capabilities.dictationEdit", method="POST", path="/v1/dictation/edit", auth="open", since="0.173.0", stream=None, path_params=(), query_params=()),
    "capabilities.keptAudio": Operation(id="capabilities.keptAudio", method="GET", path="/v1/stt/kept", auth="token", since="0.230.0", stream=None, path_params=(), query_params=()),
    "capabilities.deleteKeptAudio": Operation(id="capabilities.deleteKeptAudio", method="DELETE", path="/v1/stt/kept", auth="token", since="0.230.0", stream=None, path_params=(), query_params=()),
    "capabilities.forgetKeptAudio": Operation(id="capabilities.forgetKeptAudio", method="POST", path="/v1/stt/kept/forget", auth="token", since="0.238.0", stream=None, path_params=(), query_params=()),
    "capabilities.rerank": Operation(id="capabilities.rerank", method="POST", path="/v1/rerank", auth="open", since="0.20.0", stream=None, path_params=(), query_params=()),
    "capabilities.decide": Operation(id="capabilities.decide", method="POST", path="/v1/decide", auth="open", since="0.20.0", stream=None, path_params=(), query_params=()),
    "retrieval.searchStatus": Operation(id="retrieval.searchStatus", method="GET", path="/v1/search", auth="open", since="0.233.0", stream=None, path_params=(), query_params=()),
    "retrieval.search": Operation(id="retrieval.search", method="POST", path="/v1/search", auth="open", since="0.15.0", stream=None, path_params=(), query_params=()),
    "retrieval.searchSearxng": Operation(id="retrieval.searchSearxng", method="GET", path="/search", auth="open", since="0.233.0", stream=None, path_params=(), query_params=("q", "format", "time_range", "language",)),
    "retrieval.searchTavily": Operation(id="retrieval.searchTavily", method="POST", path="/tavily/search", auth="open", since="0.233.0", stream=None, path_params=(), query_params=()),
    "retrieval.searchAlias": Operation(id="retrieval.searchAlias", method="GET", path="/v1/search/{q}", auth="open", since="0.15.0", stream=None, path_params=("q",), query_params=("read",)),
    "capabilities.embed": Operation(id="capabilities.embed", method="POST", path="/v1/embeddings", auth="open", since="0.101.0", stream=None, path_params=(), query_params=()),
    "retrieval.extractContext": Operation(id="retrieval.extractContext", method="POST", path="/v1/extract/context", auth="open", since="0.102.0", stream=None, path_params=(), query_params=()),
    "retrieval.extract": Operation(id="retrieval.extract", method="POST", path="/v1/extract", auth="open", since="0.16.0", stream=None, path_params=(), query_params=()),
    "retrieval.ocrReaders": Operation(id="retrieval.ocrReaders", method="GET", path="/v1/ocr", auth="open", since="0.271.0", stream=None, path_params=(), query_params=()),
    "retrieval.ocr": Operation(id="retrieval.ocr", method="POST", path="/v1/ocr", auth="open", since="0.271.0", stream=None, path_params=(), query_params=()),
    "knowledge.list": Operation(id="knowledge.list", method="GET", path="/v1/kb", auth="open", since="0.101.0", stream=None, path_params=(), query_params=("view",)),
    "knowledge.create": Operation(id="knowledge.create", method="POST", path="/v1/kb", auth="open", since="0.101.0", stream=None, path_params=(), query_params=()),
    "knowledge.status": Operation(id="knowledge.status", method="GET", path="/v1/kb/{id}", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.delete": Operation(id="knowledge.delete", method="DELETE", path="/v1/kb/{id}", auth="token", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.documents": Operation(id="knowledge.documents", method="GET", path="/v1/kb/{id}/documents", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.add": Operation(id="knowledge.add", method="POST", path="/v1/kb/{id}/documents", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.page": Operation(id="knowledge.page", method="GET", path="/v1/kb/{id}/documents/{doc}", auth="open", since="0.101.0", stream=None, path_params=("id", "doc",), query_params=("page",)),
    "knowledge.removeDocument": Operation(id="knowledge.removeDocument", method="DELETE", path="/v1/kb/{id}/documents/{doc}", auth="token", since="0.101.0", stream=None, path_params=("id", "doc",), query_params=()),
    "knowledge.passage": Operation(id="knowledge.passage", method="GET", path="/v1/kb/{id}/passages/{passage}", auth="open", since="0.101.0", stream=None, path_params=("id", "passage",), query_params=()),
    "knowledge.outline": Operation(id="knowledge.outline", method="GET", path="/v1/kb/{id}/outline", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=("doc",)),
    "knowledge.search": Operation(id="knowledge.search", method="POST", path="/v1/kb/{id}/search", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.research": Operation(id="knowledge.research", method="POST", path="/v1/kb/{id}/research", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.verify": Operation(id="knowledge.verify", method="POST", path="/v1/kb/{id}/verify", auth="open", since="0.291.0", stream=None, path_params=("id",), query_params=()),
    "verify.run": Operation(id="verify.run", method="POST", path="/v1/verify", auth="open", since="0.291.0", stream=None, path_params=(), query_params=()),
    "verify.usage": Operation(id="verify.usage", method="GET", path="/v1/verify/usage", auth="open", since="0.291.0", stream=None, path_params=(), query_params=()),
    "verify.presets": Operation(id="verify.presets", method="GET", path="/v1/verify/presets", auth="open", since="0.291.0", stream=None, path_params=(), query_params=()),
    "knowledge.extract": Operation(id="knowledge.extract", method="POST", path="/v1/kb/{id}/extract", auth="open", since="0.199.0", stream="sse-when-stream", path_params=("id",), query_params=()),
    "knowledge.pictures": Operation(id="knowledge.pictures", method="POST", path="/v1/kb/{id}/pictures", auth="token", since="0.201.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.versions": Operation(id="knowledge.versions", method="GET", path="/v1/kb/{id}/versions", auth="open", since="0.203.0", stream=None, path_params=("id",), query_params=("asOf",)),
    "knowledge.changes": Operation(id="knowledge.changes", method="POST", path="/v1/kb/{id}/changes", auth="open", since="0.203.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.score": Operation(id="knowledge.score", method="POST", path="/v1/kb/{id}/score", auth="open", since="0.206.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.mark": Operation(id="knowledge.mark", method="POST", path="/v1/kb/{id}/marks", auth="token", since="0.207.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.policy": Operation(id="knowledge.policy", method="GET", path="/v1/kb/{id}/policy", auth="open", since="0.207.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.setPolicy": Operation(id="knowledge.setPolicy", method="POST", path="/v1/kb/{id}/policy", auth="token", since="0.207.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.catalog": Operation(id="knowledge.catalog", method="GET", path="/v1/kb/{id}/catalog", auth="open", since="0.259.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.setCatalog": Operation(id="knowledge.setCatalog", method="POST", path="/v1/kb/{id}/catalog", auth="token", since="0.259.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.wholeGraph": Operation(id="knowledge.wholeGraph", method="GET", path="/v1/kb/{id}/graph", auth="open", since="0.147.0", stream=None, path_params=("id",), query_params=("limit",)),
    "knowledge.graph": Operation(id="knowledge.graph", method="POST", path="/v1/kb/{id}/graph", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.notes": Operation(id="knowledge.notes", method="GET", path="/v1/kb/{id}/notes", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.note": Operation(id="knowledge.note", method="POST", path="/v1/kb/{id}/notes", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.noteStatus": Operation(id="knowledge.noteStatus", method="POST", path="/v1/kb/{id}/notes/{note}", auth="token", since="0.101.0", stream=None, path_params=("id", "note",), query_params=()),
    "knowledge.access": Operation(id="knowledge.access", method="GET", path="/v1/kb/{id}/access", auth="open", since="0.101.1", stream=None, path_params=("id",), query_params=()),
    "knowledge.setAccess": Operation(id="knowledge.setAccess", method="POST", path="/v1/kb/{id}/access", auth="token", since="0.101.1", stream=None, path_params=("id",), query_params=()),
    "knowledge.instructions": Operation(id="knowledge.instructions", method="GET", path="/v1/kb/{id}/instructions", auth="open", since="0.155.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.setInstructions": Operation(id="knowledge.setInstructions", method="POST", path="/v1/kb/{id}/instructions", auth="token", since="0.155.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.sight": Operation(id="knowledge.sight", method="GET", path="/v1/kb/{id}/sight", auth="token", since="0.270.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.setSight": Operation(id="knowledge.setSight", method="POST", path="/v1/kb/{id}/sight", auth="token", since="0.270.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.structure": Operation(id="knowledge.structure", method="GET", path="/v1/kb/{id}/structure", auth="token", since="0.273.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.buildStructure": Operation(id="knowledge.buildStructure", method="POST", path="/v1/kb/{id}/structure", auth="token", since="0.273.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.rename": Operation(id="knowledge.rename", method="POST", path="/v1/kb/{id}/name", auth="token", since="0.170.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.embed": Operation(id="knowledge.embed", method="POST", path="/v1/kb/{id}/embed", auth="open", since="0.101.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.sync": Operation(id="knowledge.sync", method="POST", path="/v1/kb/{id}/sync", auth="token", since="0.142.0", stream=None, path_params=("id",), query_params=()),
    "knowledge.pages": Operation(id="knowledge.pages", method="GET", path="/v1/kb/{id}/pages", auth="open", since="0.147.0", stream=None, path_params=("id",), query_params=("doc",)),
    "knowledge.items": Operation(id="knowledge.items", method="GET", path="/v1/kb/{id}/items", auth="open", since="0.184.0", stream=None, path_params=("id",), query_params=("kind", "q", "offset", "limit",)),
    "knowledge.reveal": Operation(id="knowledge.reveal", method="POST", path="/v1/kb/{id}/reveal", auth="token", since="0.147.0", stream=None, path_params=("id",), query_params=()),
    "context.search": Operation(id="context.search", method="POST", path="/v1/context", auth="open", since="0.147.0", stream=None, path_params=(), query_params=()),
    "destinations.list": Operation(id="destinations.list", method="GET", path="/v1/destinations", auth="token", since="0.152.0", stream=None, path_params=(), query_params=()),
    "destinations.add": Operation(id="destinations.add", method="POST", path="/v1/destinations", auth="token", since="0.152.0", stream=None, path_params=(), query_params=()),
    "destinations.get": Operation(id="destinations.get", method="GET", path="/v1/destinations/{id}", auth="token", since="0.152.0", stream=None, path_params=("id",), query_params=()),
    "destinations.update": Operation(id="destinations.update", method="PUT", path="/v1/destinations/{id}", auth="token", since="0.152.0", stream=None, path_params=("id",), query_params=()),
    "destinations.delete": Operation(id="destinations.delete", method="DELETE", path="/v1/destinations/{id}", auth="token", since="0.152.0", stream=None, path_params=("id",), query_params=()),
    "context.profiles": Operation(id="context.profiles", method="GET", path="/v1/context/profiles", auth="token", since="0.148.0", stream=None, path_params=(), query_params=()),
    "context.providers": Operation(id="context.providers", method="GET", path="/v1/context/providers", auth="open", since="0.147.0", stream=None, path_params=(), query_params=()),
    "context.configureProviders": Operation(id="context.configureProviders", method="POST", path="/v1/context/providers", auth="token", since="0.147.0", stream=None, path_params=(), query_params=()),
    "context.testProvider": Operation(id="context.testProvider", method="POST", path="/v1/context/providers/{id}/test", auth="token", since="0.147.0", stream=None, path_params=("id",), query_params=()),
    "context.syncBucket": Operation(id="context.syncBucket", method="POST", path="/v1/context/providers/{id}/sync", auth="token", since="0.147.0", stream=None, path_params=("id",), query_params=()),
    "context.uploadToBucket": Operation(id="context.uploadToBucket", method="POST", path="/v1/context/providers/{id}/upload", auth="token", since="0.147.0", stream=None, path_params=("id",), query_params=()),
    "retrieval.videoTranscript": Operation(id="retrieval.videoTranscript", method="POST", path="/v1/video/transcript", auth="open", since="0.184.0", stream=None, path_params=(), query_params=()),
    "retrieval.read": Operation(id="retrieval.read", method="POST", path="/v1/read", auth="open", since="0.14.0", stream=None, path_params=(), query_params=()),
    "retrieval.readAlias": Operation(id="retrieval.readAlias", method="GET", path="/v1/read/{url}", auth="open", since="0.14.0", stream=None, path_params=("url",), query_params=()),
    "engines.list": Operation(id="engines.list", method="GET", path="/v1/engines", auth="open", since="0.6.89", stream=None, path_params=(), query_params=("minCalls",)),
    "engines.card": Operation(id="engines.card", method="GET", path="/v1/engines/{engineKey}/card", auth="open", since="0.6.89", stream=None, path_params=("engineKey",), query_params=("entries", "minCalls",)),
    "engines.appendEntry": Operation(id="engines.appendEntry", method="POST", path="/v1/engines/{engineKey}/entries", auth="open", since="0.6.89", stream=None, path_params=("engineKey",), query_params=()),
    "skills.quarantined": Operation(id="skills.quarantined", method="GET", path="/skills-quarantined", auth="open", since="0.48.0", stream=None, path_params=(), query_params=("workdir",)),
    "a2a.card": Operation(id="a2a.card", method="POST", path="/a2a/card", auth="token", since="0.53.0", stream=None, path_params=(), query_params=()),
    "a2a.message": Operation(id="a2a.message", method="POST", path="/a2a/message", auth="token", since="0.53.0", stream=None, path_params=(), query_params=()),
    "a2a.stream": Operation(id="a2a.stream", method="POST", path="/a2a/message/stream", auth="token", since="0.53.0", stream="sse", path_params=(), query_params=()),
    "a2a.task": Operation(id="a2a.task", method="POST", path="/a2a/task", auth="token", since="0.53.0", stream=None, path_params=(), query_params=()),
    "a2a.agents": Operation(id="a2a.agents", method="GET", path="/a2a/agents", auth="token", since="0.53.0", stream=None, path_params=(), query_params=()),
    "a2a.serverCard": Operation(id="a2a.serverCard", method="GET", path="/v1/a2a/agent-card.json", auth="token", since="0.275.0", stream=None, path_params=(), query_params=()),
    "a2a.rpc": Operation(id="a2a.rpc", method="POST", path="/v1/a2a/rpc", auth="token", since="0.275.0", stream=None, path_params=(), query_params=()),
    "agents.listDefs": Operation(id="agents.listDefs", method="GET", path="/agent-defs", auth="open", since="0.48.0", stream=None, path_params=(), query_params=("workdir", "dir",)),
    "agents.getDef": Operation(id="agents.getDef", method="GET", path="/agent-defs/{agentId}", auth="open", since="0.48.0", stream=None, path_params=("agentId",), query_params=("workdir",)),
    "agents.exportPlan": Operation(id="agents.exportPlan", method="POST", path="/agent-defs/export-plan", auth="token", since="0.48.0", stream=None, path_params=(), query_params=()),
    "agents.exportDef": Operation(id="agents.exportDef", method="POST", path="/agent-defs/export", auth="token", since="0.48.0", stream=None, path_params=(), query_params=()),
    "skills.list": Operation(id="skills.list", method="GET", path="/skills", auth="open", since="0.6.64", stream=None, path_params=(), query_params=("workdir",)),
    "skills.get": Operation(id="skills.get", method="GET", path="/skills/{skillId}", auth="open", since="0.6.67", stream=None, path_params=("skillId",), query_params=("workdir",)),
    "skills.file": Operation(id="skills.file", method="GET", path="/skills/{skillId}/file/{path}", auth="open", since="0.11.4", stream=None, path_params=("skillId", "path",), query_params=("workdir",)),
    "contexts.list": Operation(id="contexts.list", method="GET", path="/v1/contexts", auth="token", since="0.141.0", stream=None, path_params=(), query_params=()),
    "contexts.create": Operation(id="contexts.create", method="POST", path="/v1/contexts", auth="token", since="0.141.0", stream=None, path_params=(), query_params=()),
    "contexts.suggest": Operation(id="contexts.suggest", method="POST", path="/v1/contexts/suggest", auth="token", since="0.141.0", stream=None, path_params=(), query_params=()),
    "contexts.get": Operation(id="contexts.get", method="GET", path="/v1/contexts/{contextId}", auth="token", since="0.141.0", stream=None, path_params=("contextId",), query_params=()),
    "contexts.remove": Operation(id="contexts.remove", method="DELETE", path="/v1/contexts/{contextId}", auth="token", since="0.141.0", stream=None, path_params=("contextId",), query_params=()),
    "contexts.edit": Operation(id="contexts.edit", method="PATCH", path="/v1/contexts/{contextId}", auth="token", since="0.141.0", stream=None, path_params=("contextId",), query_params=()),
    "contexts.items": Operation(id="contexts.items", method="POST", path="/v1/contexts/{contextId}/items", auth="token", since="0.141.0", stream=None, path_params=("contextId",), query_params=()),
    "contexts.turn": Operation(id="contexts.turn", method="GET", path="/v1/contexts/turn", auth="token", since="0.162.0", stream=None, path_params=(), query_params=("chat", "named", "closed",)),
    "contexts.resources": Operation(id="contexts.resources", method="POST", path="/v1/contexts/{contextId}/resources", auth="token", since="0.156.0", stream=None, path_params=("contextId",), query_params=()),
    "contexts.people": Operation(id="contexts.people", method="POST", path="/v1/contexts/{contextId}/people", auth="token", since="0.156.0", stream=None, path_params=("contextId",), query_params=()),
    "contexts.scope": Operation(id="contexts.scope", method="GET", path="/v1/contexts/{contextId}/scope", auth="token", since="0.141.0", stream=None, path_params=("contextId",), query_params=()),
    "contexts.verify": Operation(id="contexts.verify", method="POST", path="/v1/contexts/{contextId}/verify", auth="token", since="0.291.0", stream=None, path_params=("contextId",), query_params=()),
    "fusions.list": Operation(id="fusions.list", method="GET", path="/v1/fusions", auth="open", since="0.33.0", stream=None, path_params=(), query_params=()),
    "chat.runWorkflow": Operation(id="chat.runWorkflow", method="POST", path="/v1/workflows/run", auth="open", since="0.298.0", stream=None, path_params=(), query_params=()),
    "models.quota": Operation(id="models.quota", method="GET", path="/v1/router/quota", auth="open", since="0.298.0", stream=None, path_params=(), query_params=()),
    "gateway.cacheStats": Operation(id="gateway.cacheStats", method="GET", path="/v1/cache/stats", auth="open", since="0.298.0", stream=None, path_params=(), query_params=()),
    "gateway.cacheClear": Operation(id="gateway.cacheClear", method="DELETE", path="/v1/cache", auth="token", since="0.298.0", stream=None, path_params=(), query_params=()),
    "gateway.pluginsList": Operation(id="gateway.pluginsList", method="GET", path="/v1/plugins", auth="open", since="0.299.0", stream=None, path_params=(), query_params=("surface",)),
    "gateway.validatePluginCatalog": Operation(id="gateway.validatePluginCatalog", method="POST", path="/v1/plugins/catalog/validate", auth="open", since="0.299.0", stream=None, path_params=(), query_params=()),
    "contexts.artifactsList": Operation(id="contexts.artifactsList", method="GET", path="/v1/artifacts", auth="open", since="0.299.0", stream=None, path_params=(), query_params=("binderId",)),
    "contexts.artifactUpsert": Operation(id="contexts.artifactUpsert", method="POST", path="/v1/artifacts", auth="open", since="0.299.0", stream=None, path_params=(), query_params=()),
    "contexts.artifactGet": Operation(id="contexts.artifactGet", method="GET", path="/v1/artifacts/{artifactId}", auth="open", since="0.299.0", stream=None, path_params=("artifactId",), query_params=("preview",)),
    "contexts.artifactDelete": Operation(id="contexts.artifactDelete", method="DELETE", path="/v1/artifacts/{artifactId}", auth="open", since="0.299.0", stream=None, path_params=("artifactId",), query_params=()),
    "contexts.artifactExport": Operation(id="contexts.artifactExport", method="POST", path="/v1/artifacts/{artifactId}/export", auth="open", since="0.299.0", stream=None, path_params=("artifactId",), query_params=()),
    "gateway.fleetHosts": Operation(id="gateway.fleetHosts", method="GET", path="/v1/fleet/hosts", auth="open", since="0.299.0", stream=None, path_params=(), query_params=()),
    "gateway.fleetUpsertHost": Operation(id="gateway.fleetUpsertHost", method="POST", path="/v1/fleet/hosts", auth="token", since="0.299.0", stream=None, path_params=(), query_params=()),
    "gateway.fleetRemoveHost": Operation(id="gateway.fleetRemoveHost", method="DELETE", path="/v1/fleet/hosts/{hostId}", auth="token", since="0.299.0", stream=None, path_params=("hostId",), query_params=()),
    "gateway.fleetSelect": Operation(id="gateway.fleetSelect", method="POST", path="/v1/fleet/select", auth="open", since="0.299.0", stream=None, path_params=(), query_params=()),
    "chat.sharedSessionsList": Operation(id="chat.sharedSessionsList", method="GET", path="/v1/sessions/shared", auth="open", since="0.299.0", stream=None, path_params=(), query_params=()),
    "chat.sharedSessionCreate": Operation(id="chat.sharedSessionCreate", method="POST", path="/v1/sessions/shared", auth="open", since="0.299.0", stream=None, path_params=(), query_params=()),
    "chat.sharedSessionUpsertMember": Operation(id="chat.sharedSessionUpsertMember", method="POST", path="/v1/sessions/shared/{sessionId}/members", auth="open", since="0.299.0", stream=None, path_params=("sessionId",), query_params=()),
    "chat.sharedSessionAuthorize": Operation(id="chat.sharedSessionAuthorize", method="POST", path="/v1/sessions/shared/{sessionId}/authorize", auth="open", since="0.299.0", stream=None, path_params=("sessionId",), query_params=()),
    "redaction.teeStatus": Operation(id="redaction.teeStatus", method="GET", path="/v1/privacy/tee", auth="open", since="0.299.0", stream=None, path_params=(), query_params=()),
    "redaction.teeVerify": Operation(id="redaction.teeVerify", method="POST", path="/v1/privacy/tee/verify", auth="open", since="0.299.0", stream=None, path_params=(), query_params=()),
    "browser.status": Operation(id="browser.status", method="GET", path="/v1/browser", auth="token", since="0.59.0", stream=None, path_params=(), query_params=()),
    "browser.call": Operation(id="browser.call", method="POST", path="/v1/browser/call", auth="token", since="0.59.0", stream=None, path_params=(), query_params=()),
    "browser.stream": Operation(id="browser.stream", method="GET", path="/v1/browser/stream", auth="token", since="0.59.0", stream="sse", path_params=(), query_params=()),
    "browser.announce": Operation(id="browser.announce", method="POST", path="/v1/browser/announce", auth="token", since="0.59.0", stream=None, path_params=(), query_params=()),
    "browser.result": Operation(id="browser.result", method="POST", path="/v1/browser/result", auth="token", since="0.59.0", stream=None, path_params=(), query_params=()),
    "link.status": Operation(id="link.status", method="GET", path="/v1/link", auth="token", since="0.60.0", stream=None, path_params=(), query_params=()),
    "link.pair": Operation(id="link.pair", method="POST", path="/v1/link/pair", auth="token", since="0.60.0", stream=None, path_params=(), query_params=()),
    "link.route": Operation(id="link.route", method="POST", path="/v1/link/route", auth="token", since="0.65.0", stream=None, path_params=(), query_params=()),
    "link.tailscale": Operation(id="link.tailscale", method="GET", path="/v1/link/tailscale", auth="token", since="0.168.0", stream=None, path_params=(), query_params=()),
    "link.tailscaleSetup": Operation(id="link.tailscaleSetup", method="POST", path="/v1/link/tailscale", auth="token", since="0.168.0", stream=None, path_params=(), query_params=()),
    "link.removeDevice": Operation(id="link.removeDevice", method="DELETE", path="/v1/link/devices/{deviceId}", auth="token", since="0.60.0", stream=None, path_params=("deviceId",), query_params=()),
    "link.approvals": Operation(id="link.approvals", method="GET", path="/v1/link/approvals", auth="token", since="0.91.0", stream=None, path_params=(), query_params=()),
    "link.approvalsStream": Operation(id="link.approvalsStream", method="GET", path="/v1/link/approvals/stream", auth="token", since="0.91.0", stream="sse", path_params=(), query_params=()),
    "link.answerApproval": Operation(id="link.answerApproval", method="POST", path="/v1/link/approvals/{approvalId}", auth="token", since="0.91.0", stream=None, path_params=("approvalId",), query_params=()),
    "link.listFiles": Operation(id="link.listFiles", method="GET", path="/v1/link/files", auth="token", since="0.92.0", stream=None, path_params=(), query_params=()),
    "mcp.servers": Operation(id="mcp.servers", method="GET", path="/v1/mcp/servers", auth="token", since="0.274.0", stream=None, path_params=(), query_params=()),
    "mcp.tools": Operation(id="mcp.tools", method="GET", path="/v1/mcp/tools", auth="token", since="0.274.0", stream=None, path_params=(), query_params=("server", "refresh", "budgetMs",)),
    "mcp.call": Operation(id="mcp.call", method="POST", path="/v1/mcp/call", auth="token", since="0.274.0", stream=None, path_params=(), query_params=()),
    "mcp.tasks": Operation(id="mcp.tasks", method="GET", path="/v1/mcp/tasks", auth="token", since="0.297.0", stream=None, path_params=(), query_params=()),
    "mcp.taskGet": Operation(id="mcp.taskGet", method="GET", path="/v1/mcp/tasks/{taskId}", auth="token", since="0.297.0", stream=None, path_params=("taskId",), query_params=()),
    "mcp.taskCancel": Operation(id="mcp.taskCancel", method="DELETE", path="/v1/mcp/tasks/{taskId}", auth="token", since="0.297.0", stream=None, path_params=("taskId",), query_params=()),
}
"""Every operation in the contract, keyed by operationId — the route table the runtime executes."""

class GatewayApi:
    """Liveness, identity and pairing."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def health(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.Health":
        """Liveness, version and capabilities. Additive fields only. `version` is what every version gate reads."""
        return self._rt.request(OPERATIONS["gateway.health"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def whoami(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.WhoAmI":
        """What the gateway makes of this caller. — Gateway 0.9.0+."""
        return self._rt.request(OPERATIONS["gateway.whoami"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def policy(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.PolicyResponse":
        """Safe read-only summary of the active organisation policy, or null when unmanaged. Returns whether this gateway is managed by an organisation policy, which client settings are locked, and the client-visible enforcement rules (`agents`, `redaction`, `sandbox`). Never exposes host filesystem paths, credentials, or redaction dictionary terms. — Gateway 0.274.0+."""
        return self._rt.request(OPERATIONS["gateway.policy"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def pair_code(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.PairingCode":
        """Mint a one-time pairing code (5 minutes, one use, 5 attempts). Only a caller that already holds the token may mint one — pairing widens nothing. — Requires the gateway token. Gateway 0.9.0+."""
        return self._rt.request(OPERATIONS["gateway.pairCode"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def pair(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.Paired":
        """Exchange a pairing code for the gateway token. — Gateway 0.9.0+."""
        return self._rt.request(OPERATIONS["gateway.pair"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def audit(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.Audit":
        """The egress audit — which hosts this gateway has contacted and which its config allows. The checkable claim behind "nothing leaves the machine". Admin-gated because it names the user's model endpoints. — Requires the gateway token."""
        return self._rt.request(OPERATIONS["gateway.audit"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def hooks(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """List configured gateway-level lifecycle hooks. — Requires the gateway token. Gateway 0.281.0+."""
        return self._rt.request(OPERATIONS["gateway.hooks"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def curator_status(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Read the background brief curator's live status. — Requires the gateway token. Gateway 0.281.0+."""
        return self._rt.request(OPERATIONS["gateway.curatorStatus"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def curator_proposed(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """List brief/memory proposals generated by the background curator. — Requires the gateway token. Gateway 0.281.0+."""
        return self._rt.request(OPERATIONS["gateway.curatorProposed"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def curator_run(self, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Trigger one immediate pass of the background curator. — Requires the gateway token. Gateway 0.281.0+."""
        return self._rt.request(OPERATIONS["gateway.curatorRun"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def cache_stats(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Deterministic response cache statistics (entries, hit rate, estimated saved tokens). — Gateway 0.298.0+."""
        return self._rt.request(OPERATIONS["gateway.cacheStats"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def cache_clear(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Clear all entries from the deterministic response cache. — Requires the gateway token. Gateway 0.298.0+."""
        return self._rt.request(OPERATIONS["gateway.cacheClear"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def plugins_list(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """List installed malleable workspace plugins and projected UI slots for a surface. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["gateway.pluginsList"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def validate_plugin_catalog(self, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Validate a decentralized marketplace.json plugin catalog. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["gateway.validatePluginCatalog"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def fleet_hosts(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """List local and remote paired daemon hosts in the user's fleet. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["gateway.fleetHosts"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def fleet_upsert_host(self, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Register or update a remote host daemon in the fleet. — Requires the gateway token. Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["gateway.fleetUpsertHost"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def fleet_remove_host(self, host_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Remove a remote host daemon from the fleet. — Requires the gateway token. Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["gateway.fleetRemoveHost"], path={"hostId": host_id}, query=None, headers=headers, body=None, timeout=timeout)

    def fleet_select(self, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Select the best online daemon host matching required GPU, agent, or sandbox capabilities. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["gateway.fleetSelect"], path={}, query=query, headers=headers, body=body, timeout=timeout)


class ModelsApi:
    """What the gateway can route to."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.ModelList":
        """Every model the gateway can route to. Describes the routing table, not the disk: a bridge agent is listed whether or not the CLI is installed. From 0.6.64 each agent carries `available`; from 0.6.66 a cloud model carries `configured: false` when a turn is known to fail for something the user can fix."""
        return self._rt.request(OPERATIONS["models.list"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def quota(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """3-tier rate-limit cascade and cooldown telemetry across configured destinations. — Gateway 0.298.0+."""
        return self._rt.request(OPERATIONS["models.quota"], path={}, query=None, headers=headers, body=None, timeout=timeout)


class ChatApi:
    """The OpenAI-compatible chat endpoint, redacted and routed by the gateway."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def completions(self, body: "T.ChatCompletionRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.ChatCompletion":
        """One chat turn through the gateway (OpenAI-compatible). Redacted on the way out, restored on the way back, routed by `model`. With `stream: true` the response is `text/event-stream` of OpenAI chunk objects ending in `data: [DONE]`. Send `tools` so a redacted turn can still act: the gateway relays a tool call back with real arguments and redacts the result. `X-ChatPanel-Redaction: off` is honoured only from a token-bearing caller (0.6.69+) and is recorded in the trace. **Held when names could not be checked (gateway 0.239.0+).** With the person's setting "Hold the message if name detection fails" on (off by default), or `X-ChatPanel-Names: required` on the request, a turn bound for a model that is not on this computer is not sent when the name detector failed, timed out or is not running. The answer is **424** `{ error: { type: 'name_detection_failed', code: 'name_detection_failed', reason, message } }`, JSON also for a streaming request, and nothing went upstream. `reason` is `error`, `timeout`, `starting` or `not-running`. Try again, or have the person say to send it: `X-ChatPanel-Names: send-anyway`, honoured from the owner's own client, for that request. **Permission prompts (gateway 0.25.0+).** List a function tool named `permission_prompt` to say your client can answer an agent's "may I run this?" — the gateway strips it from what the agent sees and lets the agent ask instead of denying headlessly. The question arrives as a `tool_calls` stop on that tool, its arguments `{ tool, input, description, path, rules }`; answer with a `tool` message whose content is the JSON `{ "behavior": "allow" | "deny", "scope": "once" | "chat", "message"?: string }`. Anything else is a deny. **Two lanes.** An API destination (a cloud or local model endpoint) is a proxy hop and is open to any local caller. An AGENT destination (`codex`, `claude`, `opencode`, … — `provider_type: agent` in `GET /v1/models`) spawns a process on this machine, so the caller must hold the gateway token (0.9.0+): without it the gateway answers **401** `{ type: 'auth', code: 'agent_lane_token_required' }`. The SDKs surface that as `ForbiddenError` with `status` 401."""
        return self._rt.request(OPERATIONS["chat.completions"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def completions_stream(self, body: "T.ChatCompletionRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.ChatCompletionChunk"]]:
        """The same call with `stream: true` — one frame per chunk until `[DONE]`."""
        return self._rt.stream(OPERATIONS["chat.completions"], path={}, query=query, headers=headers, body={**dict(body), "stream": True}, timeout=timeout)

    def run_workflow(self, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Run a composable slash workflow (`/advisor`, `/loop`, or `/committee`). Executes a multi-step slash workflow over the gateway's loopback chat lane so policy, routing, and on-device PII redaction apply identically across Extension, Desktop, CLI, and SDK clients. Pass either `command` (e.g. `"/advisor ..."` ) or structured `kind` plus parameters. — Gateway 0.298.0+."""
        return self._rt.request(OPERATIONS["chat.runWorkflow"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def shared_sessions_list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """List multiplayer shared live sessions and member roles. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["chat.sharedSessionsList"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def shared_session_create(self, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Create a multiplayer shared live session with viewer/participant/approver roles. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["chat.sharedSessionCreate"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def shared_session_upsert_member(self, session_id: str, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Add or update a member's role in a multiplayer shared session (owner-only). — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["chat.sharedSessionUpsertMember"], path={"sessionId": session_id}, query=query, headers=headers, body=body, timeout=timeout)

    def shared_session_authorize(self, session_id: str, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Check whether a member's role permits an action inside a shared session. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["chat.sharedSessionAuthorize"], path={"sessionId": session_id}, query=query, headers=headers, body=body, timeout=timeout)


class RedactionApi:
    """Preview what the model would receive."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def preview(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RedactionPreview":
        """What the model would receive if this text were sent now. Runs the same redaction path as a real turn. The reply carries placeholder types, never the real values. — Gateway 0.6.62+."""
        return self._rt.request(OPERATIONS["redaction.preview"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def tee_status(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Evaluate privacy regimes (local-on-device, pii-redacted-cloud, hardware-attested-tee) across destinations. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["redaction.teeStatus"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def tee_verify(self, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Verify a hardware TEE attestation quote and optionally seal an encrypted prompt envelope. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["redaction.teeVerify"], path={}, query=query, headers=headers, body=body, timeout=timeout)


class HistoryApi:
    """The user's searchable history — chats, notes, meetings, briefs."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def search(self, body: "T.SearchRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.SearchResponse":
        """One keyword query over the warm index."""
        return self._rt.request(OPERATIONS["history.search"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def smart_search(self, body: "T.SmartSearchRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.SmartSearchResponse":
        """Several phrasings at once, rank-fused; briefs lead."""
        return self._rt.request(OPERATIONS["history.smartSearch"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def research(self, body: "T.ResearchRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.ResearchResponse":
        """A question about the person's own data, researched over the whole store. The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus `attachment`: one block to hand a model, with record ids to cite. Pass `next` back as `previous` to continue the question ("no, even later", "what was it about"). Open like the other history reads; naming a `model` (to condense long records and check the evidence) runs a model on the caller's behalf and needs the gateway token. — Gateway 0.58.0+."""
        return self._rt.request(OPERATIONS["history.research"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def related(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The records about the same thing as one record, then leads. First the records the library's links join it to (`joined: true`, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to `limit`, records that only share its words and may be another matter (`joined: false`). A list a person reads shows the joined ones."""
        return self._rt.request(OPERATIONS["history.related"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def links(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Which records are about the same thing, and the named groups they make. The library's links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. `ready: false` until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. — Gateway 0.246.0+."""
        return self._rt.request(OPERATIONS["history.links"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def facets(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One meeting, chat or note's facets and its guide. Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record's lines. Every line names its unit indices. A personal read, gated as every history read is. — Gateway 0.237.0+."""
        return self._rt.request(OPERATIONS["history.facets"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def status(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.HistoryStatus":
        """Size and freshness of the warm index (and the lossless tier from 0.10.0)."""
        return self._rt.request(OPERATIONS["history.status"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def list(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.HistoryPage":
        """A page of the warm index — metadata only, no bodies."""
        return self._rt.request(OPERATIONS["history.list"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def get(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One full warm record, optionally paged by characters."""
        return self._rt.request(OPERATIONS["history.get"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def records(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RecordsPage":
        """WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included. The lossless tier. A gateway without the SQLite store answers 501. — Gateway 0.10.0+."""
        return self._rt.request(OPERATIONS["history.records"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def put_records(self, body: "T.PutRecordsRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.PutRecordsResponse":
        """Push whole records; the gateway derives the searchable text itself. — Requires the gateway token. Gateway 0.10.0+."""
        return self._rt.request(OPERATIONS["history.putRecords"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def stream(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.HistoryStreamEvent"]]:
        """Live record changes — `hello` once, then a `records` event per change. — Gateway 0.11.0+."""
        return self._rt.stream(OPERATIONS["history.stream"], path={}, query=None, headers=headers, timeout=timeout)

    def ingest(self, body: "T.IngestRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Push flattened (lossy) records into the warm index. — Requires the gateway token."""
        return self._rt.request(OPERATIONS["history.ingest"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def index_sweep(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Find (and with `apply`, remove) index entries whose source is gone. When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base's passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, `kept-audio`). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under `ambiguous` and never removed. A dry run unless `apply` is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. — Requires the gateway token. Gateway 0.235.0+."""
        return self._rt.request(OPERATIONS["history.indexSweep"], path={}, query=query, headers=headers, body=body, timeout=timeout)


class EventsApi:
    """The durable event log, merged across every client and served as one CloudEvents 1.0 stream — metadata only (refs and counts, never content), ordered by `(host, seq)` and `causes`, never by clock (docs/event-stream-sync.md E1)."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def since(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.EventsPage":
        """The merged log above a cursor — host by host in `seq` order, as CloudEvents, paged. — Requires the gateway token. Gateway 0.24.0+."""
        return self._rt.request(OPERATIONS["events.since"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def push(self, body: "T.PushEventsRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.PushEventsResponse":
        """Push a batch of this client's durable log as CloudEvents; each event is appended once, each refusal is named. Idempotent on event id, so a retry is free. A `seq` that moves backwards for a host under a new id is a corrupt writer and is refused by itself; the rest of the batch lands. Push what lies above your entry in `cursor` (the gateway's highest `seq` per host) and stop re-sending what `rejected` names. At most 2000 events per batch. A gateway without SQLite answers 501. — Requires the gateway token. Gateway 0.24.0+."""
        return self._rt.request(OPERATIONS["events.push"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def delete(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.EventsDeleted":
        """Delete one host's slice of the merged log, or the whole log — only with `force=1`. A client's "Clear activity" reaching the copy held here. Name exactly one of `host` or `all=1`. Without `force=1` nothing is deleted: the answer is 409 `confirm_required` with `wouldDelete`, so leaving the flag off (or sending `force=0`) is a dry run, never a delete. The host's cursor entry goes with its events, so its next push starts afresh. A tailing stream gets a `deleted` frame. Idempotent: a host with nothing left deletes 0. — Requires the gateway token. Gateway 0.105.0+."""
        return self._rt.request(OPERATIONS["events.delete"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def cursor(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.EventsCursor":
        """The gateway's highest `seq` per host — what a client asks for before it pushes. — Requires the gateway token. Gateway 0.24.0+."""
        return self._rt.request(OPERATIONS["events.cursor"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def stats(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.EventsStats":
        """What the merged log measures — bytes and events per turn, per surface, per host and per day; the dedup hit-rate; tool calls; a year projected against the cap. — Requires the gateway token. Gateway 0.25.1+."""
        return self._rt.request(OPERATIONS["events.stats"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def stream(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.EventsStreamEvent"]]:
        """Tail the merged log — `hello` once, then a `cloudevent` frame per appended event; with `cursor`, the backlog above it first. — Requires the gateway token. Gateway 0.24.0+."""
        return self._rt.stream(OPERATIONS["events.stream"], path={}, query=query, headers=headers, timeout=timeout)


class MemoryApi:
    """Durable facts about the user, carried into every turn on every client."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.MemoryList":
        """Every memory."""
        return self._rt.request(OPERATIONS["memory.list"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def recall(self, body: "T.RecallRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RecallResponse":
        """The memories relevant to a text, and a prompt block that carries them."""
        return self._rt.request(OPERATIONS["memory.recall"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def remember(self, body: "T.RememberRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RememberResponse":
        """Save a durable fact. Never anonymous — `source` is recorded. — Requires the gateway token."""
        return self._rt.request(OPERATIONS["memory.remember"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def forget(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Forget memories matching an id or words. — Requires the gateway token."""
        return self._rt.request(OPERATIONS["memory.forget"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def sync(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.MemorySyncResponse":
        """Two-way merge in one round trip — push what you have, receive the full set. — Requires the gateway token."""
        return self._rt.request(OPERATIONS["memory.sync"], path={}, query=query, headers=headers, body=body, timeout=timeout)


class ThreadsApi:
    """The person's chats, asked by one another — any chat's own model answers in it."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def send(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Ask one of the person's chats and get its answer; the exchange is added to that chat. The chat's own model or coding agent answers, in that chat (its agent session is resumed), and the question — framed with who asked — and the answer are appended to it. A caller acting for an agent should ask the person first; `dryRun` returns the chat's title and model for that question without running anything. — Requires the gateway token. Gateway 0.69.0+."""
        return self._rt.request(OPERATIONS["threads.send"], path={}, query=query, headers=headers, body=body, timeout=timeout)


class PrefsApi:
    """The settings every client shares."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def get(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.Prefs":
        """The shared sections, or only their stamps. — Gateway 0.6.77+."""
        return self._rt.request(OPERATIONS["prefs.get"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def put(self, body: "T.PrefsWrite", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.PrefsWriteResult":
        """Write sections; per-section last-writer-wins by stamp. — Gateway 0.6.77+."""
        return self._rt.request(OPERATIONS["prefs.put"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def delete(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Remove one section. — Gateway 0.6.77+."""
        return self._rt.request(OPERATIONS["prefs.delete"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def export_settings(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.SettingsExport":
        """Every setting and key, to move to a new machine. The shared settings tree (the prefs document's sections) and the gateway's own config — destinations with their keys, search APIs with theirs, redaction, tools, sandbox hosts. What belongs to this machine (its address, tokens, Pro, the Link route, the engines the Runtime installed, paths) is left out and named in `gateway.notCarried`. The answer carries secrets: seal it (an encrypted ChatPanel backup) before it leaves the loopback. — Requires the gateway token. Gateway 0.231.0+."""
        return self._rt.request(OPERATIONS["prefs.exportSettings"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def import_settings(self, body: "T.SettingsImport", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.SettingsImportResult":
        """Put an export from another machine back. `settings` goes to the prefs document stamped now, so every client takes it; `gateway` is merged into the config and validated as a settings save is — a refused part refuses the whole import. This machine's own address, tokens and paths are never taken from the file. — Requires the gateway token. Gateway 0.231.0+."""
        return self._rt.request(OPERATIONS["prefs.importSettings"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def events(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.PrefsEvent"]]:
        """Live — which sections another client wrote. — Gateway 0.6.77+."""
        return self._rt.stream(OPERATIONS["prefs.events"], path={}, query=None, headers=headers, timeout=timeout)


class TasksApi:
    """Agent tasks — goals the agent carries out on its own, in a browser of its own, waiting on its person for sign-ins and payments."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Agent tasks, newest first, as list rows — no goal, no log. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.request(OPERATIONS["tasks.list"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def create(self, body: "T.TaskCreate", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Start a task — a durable turn or autonomous background job on the gateway. Queued at once and picked up by the gateway's task host, which runs it with every window closed and resumes it after a restart. Set `tier: "turn"` for a fast durable turn that promotes in-place to a background job only when it uses browser control, a coding agent, an ask, or sustained multi-step work, or `tier: "job"` to start directly as a background job. Pass a specific model id, `"auto"` / `"router:auto"` to let the gateway choose via its model router, or omit `model` to use `tasks.model` (falling back to auto-routing over available gateway models when `tasks.model` is empty). A payment, a booking or sending the person's details waits for their Allow; a sign-in or a bot check shows the browser window and waits for I'm done. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.request(OPERATIONS["tasks.create"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def stream(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.TasksStreamEvent"]]:
        """Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.stream(OPERATIONS["tasks.stream"], path={}, query=None, headers=headers, timeout=timeout)

    def show(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Show a task's browser window on this computer — never from another device. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.request(OPERATIONS["tasks.show"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def open_browser(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Open the tasks' own browser on this screen, to sign in to sites. Starts the gateway's separate Chrome profile SHOWN (not headless) on `url`, or a blank page, so the person signs in to the sites tasks will use; the cookies stay in that profile. No task is needed. A running task's tab is kept and reopened where it was. Local only: it acts on this computer's screen. `url` must be an http(s) address, as a task's own browser_open. — Requires the gateway token. Gateway 0.229.0+."""
        return self._rt.request(OPERATIONS["tasks.openBrowser"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def get(self, task_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One task — the whole record — goal, step log, what it waits on, its result — and its list row. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.request(OPERATIONS["tasks.get"], path={"taskId": task_id}, query=None, headers=headers, body=None, timeout=timeout)

    def delete(self, task_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Remove a finished task; a live one is refused — stop it first. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.request(OPERATIONS["tasks.delete"], path={"taskId": task_id}, query=None, headers=headers, body=None, timeout=timeout)

    def follow(self, task_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.TaskEvent"]]:
        """Follow one task live — the whole record now, then again on every move. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.stream(OPERATIONS["tasks.follow"], path={"taskId": task_id}, query=None, headers=headers, timeout=timeout)

    def steer(self, task_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Tell a task something while it runs; it reads it at its next step. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.request(OPERATIONS["tasks.steer"], path={"taskId": task_id}, query=query, headers=headers, body=body, timeout=timeout)

    def answer(self, task_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Answer what a task waits on — one of the choices its need lists. `takeover` takes done, skip or stop; `approve` takes allow, deny or stop; `question` takes reply (with text) or stop. An ask answered elsewhere or expired is a 409. An ask nobody answers within 30 minutes pauses the task — silence approves nothing. `via: channel` marks an answer relayed from a chat app (Telegram), which is not end-to-end encrypted: it may say no to anything, but `allow` on an approval whose `commit` is always asked (pay, book, delete, signin, account, publish) or unknown is a 400 — that yes is given only in ChatPanel itself. Since 0.189.0. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.request(OPERATIONS["tasks.answer"], path={"taskId": task_id}, query=query, headers=headers, body=body, timeout=timeout)

    def stop(self, task_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Stop a task, in any state that is not already final. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.request(OPERATIONS["tasks.stop"], path={"taskId": task_id}, query=None, headers=headers, body=None, timeout=timeout)

    def set_approvals(self, task_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Change who says yes to the task's commits — ask, auto or never — read at its next commit. — Requires the gateway token. Gateway 0.188.0+."""
        return self._rt.request(OPERATIONS["tasks.setApprovals"], path={"taskId": task_id}, query=query, headers=headers, body=body, timeout=timeout)

    def resume(self, task_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Let a paused task go on, optionally with more budget. — Requires the gateway token. Gateway 0.187.0+."""
        return self._rt.request(OPERATIONS["tasks.resume"], path={"taskId": task_id}, query=query, headers=headers, body=body, timeout=timeout)

    def follow_up(self, task_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Follow up an ended task in the same task — it runs again with these words. A done, failed or stopped task is reopened (events agent-task.js v6): the exchange it ended on moves to `turns`, `ask` holds the new words, and it runs on its own approvals with a fresh step and time budget, its model reading the earlier turns as the conversation. A task still running, waiting or paused answers 409 — steer, answer or resume it instead. A gateway from before this route answers 404 `no such task route`. — Requires the gateway token. Gateway 0.228.0+."""
        return self._rt.request(OPERATIONS["tasks.followUp"], path={"taskId": task_id}, query=query, headers=headers, body=body, timeout=timeout)


class RoutinesApi:
    """Routines — a task that starts itself on a schedule, from the gateway, with every window closed."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Routines, oldest first, as list rows — no goal. — Requires the gateway token. Gateway 0.190.0+."""
        return self._rt.request(OPERATIONS["routines.list"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def create(self, body: "T.RoutineCreate", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Make a routine — a goal the task host starts as a fresh task on a schedule. Each run is a new task (`from: schedule`) in the routine's approval mode, so its asks reach the person wherever task asks do. A routine runs at most every 15 minutes; a run whose last run is still going or waiting is skipped and the routine's `note` says so. Missed runs while the computer was off follow `onMissed`. At most 50 routines. — Requires the gateway token. Gateway 0.190.0+."""
        return self._rt.request(OPERATIONS["routines.create"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def get(self, routine_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One routine, with its goal. — Requires the gateway token. Gateway 0.190.0+."""
        return self._rt.request(OPERATIONS["routines.get"], path={"routineId": routine_id}, query=None, headers=headers, body=None, timeout=timeout)

    def update(self, routine_id: str, body: "T.RoutinePatch", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on. Switching one back on, or moving its schedule, starts it from now; the runs it missed while off are not owed. — Requires the gateway token. Gateway 0.190.0+."""
        return self._rt.request(OPERATIONS["routines.update"], path={"routineId": routine_id}, query=query, headers=headers, body=body, timeout=timeout)

    def delete(self, routine_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Delete a routine. The tasks it started stay. — Requires the gateway token. Gateway 0.190.0+."""
        return self._rt.request(OPERATIONS["routines.delete"], path={"routineId": routine_id}, query=None, headers=headers, body=None, timeout=timeout)

    def run(self, routine_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Start a run now. The schedule stays where it was; a run still going is a 409. — Requires the gateway token. Gateway 0.190.0+."""
        return self._rt.request(OPERATIONS["routines.run"], path={"routineId": routine_id}, query=None, headers=headers, body=None, timeout=timeout)


class TeamsApi:
    """Team runs — the board every client can read."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """List all configured teams (built-ins + custom) and starter project templates. — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["teams.list"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def save(self, body: "T.TeamDefinition", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Validate and save a team (promoting inline roles to agent cards). — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["teams.save"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def delete(self, team_name: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Delete a custom team definition. — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["teams.delete"], path={"teamName": team_name}, query=None, headers=headers, body=None, timeout=timeout)

    def list_hooks(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """List configured HITL webhooks and recent delivery attempts. — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["teams.listHooks"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def add_hook(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Register a webhook for away-from-desk human-in-the-loop board notifications (ask, done, failed, post). — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["teams.addHook"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def delete_hook(self, hook_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Remove a registered board webhook. — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["teams.deleteHook"], path={"hookId": hook_id}, query=None, headers=headers, body=None, timeout=timeout)

    def compose(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Auto-compose a multi-agent team for a goal and preview model appointments. — Requires the gateway token. Gateway 0.276.0+."""
        return self._rt.request(OPERATIONS["teams.compose"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def start(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Start a gateway-hosted multi-agent team run for a goal or saved team. Executes the team server-side on the gateway (surviving browser/app closes) and returns immediately with `runId` so clients can follow live progress over `GET /v1/teams/runs/{runId}/events`. — Requires the gateway token. Gateway 0.276.0+."""
        return self._rt.request(OPERATIONS["teams.start"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def list_runs(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The board — recent runs, newest first. — Gateway 0.6.78+."""
        return self._rt.request(OPERATIONS["teams.listRuns"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def create_run(self, body: "T.TeamRunCreate", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Open a run record. — Gateway 0.6.78+."""
        return self._rt.request(OPERATIONS["teams.createRun"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def stream(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.TeamsStreamEvent"]]:
        """Run changes, pushed — `hello` once, then a `run` notice whenever a run is created, moves or is removed. A Runs or Board view listens here and re-reads a run (`GET /v1/teams/runs/{runId}`) or the list only when a notice names one, instead of polling. Facts only — a task's streamed text never produces a notice. Staleness is judged by the clock, not by an event, so a view keeps a slow re-read beside the stream. — Requires the gateway token. Gateway 0.55.0+."""
        return self._rt.stream(OPERATIONS["teams.stream"], path={}, query=None, headers=headers, timeout=timeout)

    def get_run(self, run_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One run, optionally with its events. — Gateway 0.6.78+."""
        return self._rt.request(OPERATIONS["teams.getRun"], path={"runId": run_id}, query=query, headers=headers, body=None, timeout=timeout)

    def delete_run(self, run_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Remove a run; a live one is stopped first. — Gateway 0.6.110+."""
        return self._rt.request(OPERATIONS["teams.deleteRun"], path={"runId": run_id}, query=None, headers=headers, body=None, timeout=timeout)

    def run_events(self, run_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.RunEvent"]]:
        """Tail a run — the record first, replay from `after`, then live. — Gateway 0.6.78+."""
        return self._rt.stream(OPERATIONS["teams.runEvents"], path={"runId": run_id}, query=query, headers=headers, timeout=timeout)

    def append_run_events(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The running client appends events. — Gateway 0.6.78+."""
        return self._rt.request(OPERATIONS["teams.appendRunEvents"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def stop_run(self, run_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Ask the running client to stop. — Gateway 0.6.78+."""
        return self._rt.request(OPERATIONS["teams.stopRun"], path={"runId": run_id}, query=None, headers=headers, body=None, timeout=timeout)

    def answer(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """A person answers an ask on the board. — Gateway 0.6.81+."""
        return self._rt.request(OPERATIONS["teams.answer"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def decide(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Approve or reject a post. — Gateway 0.6.81+."""
        return self._rt.request(OPERATIONS["teams.decide"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def post(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Post a note to a thread. — Gateway 0.6.81+."""
        return self._rt.request(OPERATIONS["teams.post"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def open_thread(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Open a new discussion thread on a run's board. — Requires the gateway token. Gateway 0.275.0+."""
        return self._rt.request(OPERATIONS["teams.openThread"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def reply(self, run_id: str, thread_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Post a follow-up in a board thread and wake an agent to research and answer in-thread. — Requires the gateway token. Gateway 0.276.0+."""
        return self._rt.request(OPERATIONS["teams.reply"], path={"runId": run_id, "threadId": thread_id}, query=query, headers=headers, body=body, timeout=timeout)

    def remove_thread(self, run_id: str, thread_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """A person removes a thread from the board. — Gateway 0.6.106+."""
        return self._rt.request(OPERATIONS["teams.removeThread"], path={"runId": run_id, "threadId": thread_id}, query=None, headers=headers, body=None, timeout=timeout)

    def handoff(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Continue a task on another model. — Gateway 0.6.85+."""
        return self._rt.request(OPERATIONS["teams.handoff"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def checkpoint(self, run_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """What a client needs to resume a run whose client went away. — Gateway 0.6.85+."""
        return self._rt.request(OPERATIONS["teams.checkpoint"], path={"runId": run_id}, query=None, headers=headers, body=None, timeout=timeout)

    def claim(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """A client takes a stopped or stale run over. — Gateway 0.6.85+."""
        return self._rt.request(OPERATIONS["teams.claim"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def lease(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Claim, renew, or release a fenced epoch lease on a team run. — Requires the gateway token. Gateway 0.275.0+."""
        return self._rt.request(OPERATIONS["teams.lease"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def wake(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Wake a waiting or paused task on a team run. — Requires the gateway token. Gateway 0.275.0+."""
        return self._rt.request(OPERATIONS["teams.wake"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def resume(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Resume a stalled, waiting, or checkpointed run server-side on the gateway. — Requires the gateway token. Gateway 0.276.0+."""
        return self._rt.request(OPERATIONS["teams.resume"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def context(self, run_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Build a structured markdown context document for chatting about a board or thread. — Requires the gateway token. Gateway 0.276.0+."""
        return self._rt.request(OPERATIONS["teams.context"], path={"runId": run_id}, query=query, headers=headers, body=None, timeout=timeout)

    def view(self, run_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Pre-folded UI view model of a board run (plan, cited Final Answer, waiting asks, feed). — Requires the gateway token. Gateway 0.276.0+."""
        return self._rt.request(OPERATIONS["teams.view"], path={"runId": run_id}, query=None, headers=headers, body=None, timeout=timeout)

    def fork(self, run_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Fork an existing board with a refined direction, carrying forward approved findings and Final Answer. — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["teams.fork"], path={"runId": run_id}, query=query, headers=headers, body=body, timeout=timeout)

    def export(self, run_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Export a board as a standalone Markdown report (with numbered citations) or JSON bundle. — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["teams.export"], path={"runId": run_id}, query=query, headers=headers, body=None, timeout=timeout)


class ProjectsApi:
    """The project record — the page a goal starts on and everything done for it."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def start(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Start a long-running multi-round Project loop (Executive → Jobs → Board Runs) directly on the gateway. — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["projects.start"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def list(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Projects, newest activity first, jobs counted. — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.list"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def create(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Open a record (idempotent) or update the page. — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.create"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def job_board(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Every open posting across projects. — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.jobBoard"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def get(self, project_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The record — jobs, runs, spend, decisions, report. — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.get"], path={"projectId": project_id}, query=query, headers=headers, body=None, timeout=timeout)

    def delete(self, project_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Remove a project record. — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.delete"], path={"projectId": project_id}, query=None, headers=headers, body=None, timeout=timeout)

    def events(self, project_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.RunEvent"]]:
        """Tail a project — hello, replay, then live. — Gateway 0.6.90+."""
        return self._rt.stream(OPERATIONS["projects.events"], path={"projectId": project_id}, query=query, headers=headers, timeout=timeout)

    def append_events(self, project_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The executive loop appends (status, run.linked, run.spent, decision, report). — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.appendEvents"], path={"projectId": project_id}, query=query, headers=headers, body=body, timeout=timeout)

    def post_job(self, project_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Post a job. — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.postJob"], path={"projectId": project_id}, query=query, headers=headers, body=body, timeout=timeout)

    def patch_job(self, project_id: str, job_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Move a job along its state machine. — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.patchJob"], path={"projectId": project_id, "jobId": job_id}, query=query, headers=headers, body=body, timeout=timeout)

    def applications(self, project_id: str, job_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """The pool applies at once; `prompt` is the evaluator's, for a structured call. — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.applications"], path={"projectId": project_id, "jobId": job_id}, query=query, headers=headers, body=None, timeout=timeout)

    def recruit(self, project_id: str, job_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """One pass — fit recomputed, the evaluation read through the schema, the pick landed as events. — Gateway 0.6.90+."""
        return self._rt.request(OPERATIONS["projects.recruit"], path={"projectId": project_id, "jobId": job_id}, query=query, headers=headers, body=body, timeout=timeout)


class AgentsApi:
    """Attested per-agent scorecards."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """List all available agent cards (built-in pool + custom agents). — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["agents.list"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def save(self, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Create or update an agent card in the shared pool. — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["agents.save"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def delete(self, agent_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Delete a custom agent card from the shared pool. — Requires the gateway token. Gateway 0.277.0+."""
        return self._rt.request(OPERATIONS["agents.delete"], path={"agentId": agent_id}, query=None, headers=headers, body=None, timeout=timeout)

    def scorecards(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Every agent's scorecard. — Gateway 0.6.87+."""
        return self._rt.request(OPERATIONS["agents.scorecards"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def scorecard(self, agent_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """One agent's attested scorecard. — Gateway 0.6.87+."""
        return self._rt.request(OPERATIONS["agents.scorecard"], path={"agentId": agent_id}, query=None, headers=headers, body=None, timeout=timeout)

    def rate(self, agent_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """A person rates the agent's work on a run, task or job. — Gateway 0.6.87+."""
        return self._rt.request(OPERATIONS["agents.rate"], path={"agentId": agent_id}, query=query, headers=headers, body=body, timeout=timeout)

    def list_defs(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The agent definitions on this machine, from every tool that writes one. `.claude/agents/*.md`, `.codex/agents/*.toml`, `~/.chatpanel/agents/*.json` and the project-local equivalents, each read in its own dialect and returned in one shape. No prompts — `promptChars` only, for the same reason `GET /skills` omits them. — Gateway 0.48.0+."""
        return self._rt.request(OPERATIONS["agents.listDefs"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def get_def(self, agent_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One agent definition, prompt included. — Gateway 0.48.0+."""
        return self._rt.request(OPERATIONS["agents.getDef"], path={"agentId": agent_id}, query=query, headers=headers, body=None, timeout=timeout)

    def export_plan(self, body: "T.AgentExportRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AgentExportPlan":
        """What an export would write, and what the target cannot carry — without writing it. A separate call from the export itself, deliberately: "show me what you are about to do to my Claude Code directory" is a question a person answers before saying yes, and a dry run sharing a code path with the real thing is one edit away from not being dry. — Requires the gateway token. Gateway 0.48.0+."""
        return self._rt.request(OPERATIONS["agents.exportPlan"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def export_def(self, body: "T.AgentExportRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Write an agent definition into another tool's folder. Only from a named action. The file is backed up before it is touched, and one ChatPanel did not write — or one edited since it did — is refused with `NOT_OURS` unless `overwrite` is set. Which of those applies is what `export-plan` reports as `status`. — Requires the gateway token. Gateway 0.48.0+."""
        return self._rt.request(OPERATIONS["agents.exportDef"], path={}, query=query, headers=headers, body=body, timeout=timeout)


class CapabilitiesApi:
    """The small non-generative models this gateway provides — discovery, and one standard signature per capability (docs/capability-endpoints.md)."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.CapabilitiesDocument":
        """What this provider can do — which capabilities, models, measured cost and runtime state. The discovery document a client chooses a provider from: one entry per capability (`detect`, `stt`, `tts` today; `decide`, `rerank`, `embed` as they land), each at its standard route, with the models it can serve, the loaded model's own label vocabulary (`detect`), the measured latency record, and the runtime's state. Never loads a model. — Gateway 0.13.0+."""
        return self._rt.request(OPERATIONS["capabilities.list"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def detect(self, body: "T.DetectRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.DetectResponse":
        """Find entities in text — the model's own labels, with offsets and scores. The standard `detect` signature over the in-process entity detector. Labels are the model's own (`private_person`, `PER`, `GIVENNAME`…) — the client maps them; the vocabulary is listed by `GET /v1/capabilities`. `budgetMs` is refused (503 `over_budget`) from the provider's own latency record before the model runs, never missed. An engine that is still loading answers 503 `detector_unready`; an empty `entities` on 200 means the model found nothing. Raw text reaches the model here and nowhere else — this route is loopback-only like the rest of the gateway. — Gateway 0.13.0+."""
        return self._rt.request(OPERATIONS["capabilities.detect"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def dictation_edit_status(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.DictationEditStatus":
        """Whether spoken edits work right now — for a settings page to say plainly. The edit engine's state (`ready`, `loading`, `downloading`, `error` with its reason, `off` until first use), its model, whether the model is on disk, and whether the gateway has the feature enabled. Read-only: it never starts the engine or downloads anything. — Gateway 0.173.5+."""
        return self._rt.request(OPERATIONS["capabilities.dictationEditStatus"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def dictation_edit(self, body: "T.DictationEditRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.DictationEditResponse":
        """What a finished dictation utterance does — words to write, or an edit — decided in milliseconds. ChatPanel's narrow model (ChatPanel/dictation-edit-mmbert-small on Hugging Face, MIT) reads one finished utterance with the end of what was written and classifies it: `text` (the usual case), `scratch`, `replace`, `change`, `rename_speaker`, `language`, `transform` (a rewrite request) or `transform_stop`. It never generates text: the words of an edit are the utterance's own. The CLIENT applies the decision with `@chatpanel/events` `dictation-edit.js`, whose rules keep what was heard (nothing removed by voice in a room or a meeting, a large removal asks first, the original kept for Undo). The first request starts the engine (a one-time download); until it is ready, when `dictationEdit.enabled` is false, and on any failure the answer is `text` — the words written as heard. The npm gateway runs the model; the standalone binary answers `text` with `state: error`. — Gateway 0.173.0+."""
        return self._rt.request(OPERATIONS["capabilities.dictationEdit"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def kept_audio(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KeptAudio":
        """The audio the person chose to keep — how much, and where. With Settings › Speech "Keep the audio of recordings and dictations" on (off unless turned on), a client opens each speech session with `keep: true` and the gateway keeps that session on this computer: `audio.wav` (16 kHz mono), `events.jsonl` (its lines and the voice edits decided on it) and `session.json`, one folder per session under `folder` (0700, files 0600; never in a backup or a sync, never sent anywhere). Counts, sizes and paths — never the audio or the words. Local only: it describes files on this computer. — Requires the gateway token. Gateway 0.230.0+."""
        return self._rt.request(OPERATIONS["capabilities.keptAudio"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def delete_kept_audio(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Delete all the kept audio. Removes every kept session's folder. A session still being recorded is not cut: it is counted in `skipped` and kept until it ends. Local only. — Requires the gateway token. Gateway 0.230.0+."""
        return self._rt.request(OPERATIONS["capabilities.deleteKeptAudio"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def forget_kept_audio(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KeptAudioRemoved":
        """Delete the audio kept of these meetings. Deleting a meeting deletes the audio kept of it: a tombstone sent to `PUT /v1/history/records` does it by itself. This is for a client whose records are not synced here. Only sessions kept for the meetings named go; one still recording goes when it ends (`recording`), and one that could not be removed is counted in `failed` and tried again at the next deletion or sweep. Ask only a gateway whose `GET /v1/stt/kept` says `forgets`. Local only. — Requires the gateway token. Gateway 0.238.0+."""
        return self._rt.request(OPERATIONS["capabilities.forgetKeptAudio"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def rerank(self, body: "T.RerankRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RerankResponse":
        """Order documents by relevance to a query — a cross-encoder, no language model. The Cohere / Jina rerank shape, served BY PROXY: the gateway forwards to the reranker it is pointed at — the `reranker` container started under Settings › Runtime (Text Embeddings Inference with `BAAI/bge-reranker-v2-m3`, loopback-only), or the server `capabilities.rerank` names — through the adapter that speaks its wire, and validates the answer against the contract before it leaves (a wrong shape is 502 `bad_shape`, never a bad order). `budgetMs` is refused (503 `over_budget`) from the gateway's own latency record before dialling. 404 `no_provider` until a provider is configured; 503 `provider_unavailable` when it does not answer. `GET /v1/capabilities` lists it only while configured. — Gateway 0.20.0+."""
        return self._rt.request(OPERATIONS["capabilities.rerank"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def decide(self, body: "T.DecideRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.DecideResponse":
        """Typed decisions over a text — a choice, a score or a yes/no, each with a probability. ChatPanel's `decide` signature (docs/capability-endpoints.md §4.2): `state` is the text judged, `questions` are keyed by identifier — a `choice` picks one of its `options`, a `score` places the state on `options` read as an ordered rubric, a `noul` is yes/no. Served BY PROXY through the adapter the config names: the `opendecision` container started under Settings › Runtime (TypeSafe's `/v1/systemone` shape, loopback-only), or a server `capabilities.decide` names (a Jev endpoint with a token, another gateway). `calibrated` in the response says whether `p` may be read as a probability — an NLI concentration (OpenDecision) is not one. Errors as `/v1/rerank`. — Gateway 0.20.0+."""
        return self._rt.request(OPERATIONS["capabilities.decide"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def embed(self, body: "T.EmbedRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.EmbedResponse":
        """One unit vector per input — OpenAI-shaped embeddings, in the gateway's own process by default. The `embed` capability (docs/capability-endpoints.md C4), served since 0.101.0 by the in-process embedder (`Xenova/multilingual-e5-small` by default, 384 dimensions, q8 on the ONNX runtime; `Xenova/all-MiniLM-L6-v2` as the lighter English-only pick) — or by the server `capabilities.embed` names, through its adapter. `input` is a string or up to 256 strings; `kind` says whether they are queries or passages (E5 prefixes each). The vectors are unit length, so cosine is a dot product. 503 `provider_warming` while the model downloads (the first call starts it; a caller is never held), 404 `no_provider` when it is turned off (`capabilities.embed.provider = none`), `budgetMs` refused from the record like every capability. The knowledge base (`/v1/kb`) uses this for its vector lane; it works on words and the graph until the model is on disk. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["capabilities.embed"], path={}, query=query, headers=headers, body=body, timeout=timeout)


class RuntimeApi:
    """What runs processes for the user and how — the process sandbox (through the bridge), the container engine on this machine, and the services the gateway runs for the user (docs/sandboxing.md S1)."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def status(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RuntimeDocument":
        """The runtime — the process sandbox, what is running now, the container engine, the services. One document for Settings › Runtime. `sandbox` is the bridge's own (`/health.sandbox`: enabled, mode `open` | `allowlist` | `none`, the runtime found, the reason when none, the global `extras`, whether a process can get a session of its own, and `refused` — the last hosts any process was refused, names only). `processes` lists every local MCP server running for the user with its sandbox record and the hosts it was refused, and the warm agent processes. `engines` says which container engine exists (`podman` first, `docker`) and whether it can run a container now; when none does, `install` carries the command for this platform — shown to the person, never run by the gateway. `services` is the catalogue: `searxng` with its state (`no-engine` | `engine-stopped` | `absent` | `stopped` | `running`), its loopback URL and whether it answers. — Gateway 0.19.0+."""
        return self._rt.request(OPERATIONS["runtime.status"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def recipe(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RuntimeRecipe":
        """What a GGUF repo runs as on this machine, before anything is downloaded. For llama.cpp: the repo's file list read from Hugging Face, and 64 KB of one weights file's header for its architecture. Answers the quant picked (Q4_K_M when none is named), every quant with its size and whether it fits in about three quarters of the machine's memory, the vision projector and the speculative-decoding draft the repo ships (with the `--spec-type` its name means), and the layout chosen — `alt` when the repo also carries the weights as `.gguf_file` and only that layout is one the installed llama.cpp knows. A repo whose architecture the installed llama.cpp cannot load is a 400 with `code: unsupported_arch`. Nothing is saved; a start pulls the same recipe. — Requires the gateway token. Gateway 0.122.0+."""
        return self._rt.request(OPERATIONS["runtime.recipe"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def plan(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RuntimePlan":
        """Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free. Checked against what Heatwatch (an optional macOS tool on `127.0.0.1:7878`) says is reclaimable NOW, with the apps to close when it is short — or, without Heatwatch, against the machine's total memory, and `source` says which (`heatwatch` | `total-memory`). The KV cache is counted from the model's `config.json` when it is in the gateway's model cache (`contextCounted` says whether it was). A model the catalogue does not list needs `need_mb`. A native service's start makes the same check and refuses a model that does not fit what is free, unless the start says `force: true`. `runtime.heatwatch: false` stops the gateway asking Heatwatch. — Gateway 0.74.0+."""
        return self._rt.request(OPERATIONS["runtime.plan"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def engine(self, name: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RuntimeActionResult":
        """Start the container engine (Podman — creates and starts its machine where one is needed). `{ action: 'start' }`. Podman on macOS and Windows runs containers in a machine: made on first start (`podman machine init`), then started. Linux Podman is rootless and needs nothing. Docker is not started by the gateway — the response says so. — Requires the gateway token. Gateway 0.19.0+."""
        return self._rt.request(OPERATIONS["runtime.engine"], path={"name": name}, query=query, headers=headers, body=body, timeout=timeout)

    def plugins(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RuntimePlugins":
        """Every engine — a brought one's manifest, a built-in's summary — and the manifests refused, with their reasons. Engines brought as manifests (events engine-manifest.js; hub docs/runtime-plugins.md) are listed beside the built-in ones. A manifest that does not validate is never half-loaded; it is listed under `refused`. — Requires the gateway token. Gateway 0.166.0+."""
        return self._rt.request(OPERATIONS["runtime.plugins"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def add_plugin(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RuntimePlugins":
        """Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine's owner only. A local manifest names a program to run, so only the gateway's own credential may add one — never an agent, an issued key or a linked phone. Its install command is shown to the person, never run. — Requires the gateway token. Gateway 0.166.0+."""
        return self._rt.request(OPERATIONS["runtime.addPlugin"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def remove_plugin(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RuntimePlugins":
        """Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced. — Requires the gateway token. Gateway 0.166.0+."""
        return self._rt.request(OPERATIONS["runtime.removePlugin"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def service(self, id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.RuntimeActionResult":
        """Start or stop a catalogue service, or pick a capability container's model — each runs loopback-only and the gateway points at it. `{ action: 'start' | 'stop' }`. `start` brings the engine up if it is not, runs the service's container from its kit (SearXNG: `127.0.0.1:8888`, JSON on, the limiter off, a random secret, capabilities dropped; `reranker` on 8889 and `opendecision` on 8890 with the shared model cache mounted, gateway 0.20+) — the first start pulls the image — waits for it to answer, and sets the config that points the gateway at it (`search.searxng.url`; `capabilities.rerank` / `capabilities.decide`, so `/v1/rerank` and `/v1/decide` are served and listed). `stop` stops the container and clears what it set. `{ action: 'model', model }` (gateway 0.22+) picks the model a capability container runs — an id from its catalogue (`GET /v1/runtime` `services.<id>.models`) or a Hugging Face `owner/name` — gated by the container ENGINE's memory (a model it cannot hold is refused with the command that raises the ceiling); the container is re-created with the pick and restarted when it ran. A native engine (`llama` and the other model runners) takes the same actions, and more: `pull` downloads the picked model with progress (gateway 0.171+: a big file in parallel, resumable ranges), `cancel` stops the job on the row (a download keeps its partial file, so `pull` again resumes), `install` / `update` / `build` manage the runner, `tune` / `profile` set the model's settings, and `{ action: 'delete-model', model }` (gateway 0.172+) removes a downloaded model's files from the disk — refused for the model the engine is running; `freed` says how many bytes. — Requires the gateway token. Gateway 0.19.0+."""
        return self._rt.request(OPERATIONS["runtime.service"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)


class RetrievalApi:
    """Web retrieval — search through the provider the user chose, and a page as LLM-ready Markdown, cited where it landed, with its sections (docs/web-retrieval.md)."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def search_status(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.SearchStatus":
        """The search router's state — every engine in the order it would ask them, each with its record and budget. Since gateway 0.233.0 every search goes through one router (one ranking for SearXNG, the results pages and the person's search APIs): the engines that keep coming back with results on this machine first, the person's pinned engines above them, each provider's budget deciding only whether it can be asked now. This is that state: `engines` in the order the router takes them — `pinned` or Auto, `score`, `success` (share of recent searches with usable results), `ms` (typical latency), `lastFailure`, and for a provider `windows` (cap, used and headroom per second/minute/hour) and `allowance` (left this period, its limit, `resetAt`, and `source`: `provider` when its usage answer said so, `counted` when counted here). Counts and names only — never a key, never a query. — Gateway 0.233.0+."""
        return self._rt.request(OPERATIONS["retrieval.searchStatus"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def search(self, body: "T.WebSearchRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.WebSearchResponse":
        """Search the web through the provider this gateway is configured with; optionally read the top results in the same request. The `search` capability (docs/web-retrieval.md §4.1). Providers are listed by `GET /v1/capabilities`: `serp` (a results page fetched and read with the shared rules — no install, the default) and `searxng` (the user's own metasearch, preferred the moment it answers). `read: N` reads the top N results in parallel in this request, each carrying a §4.2 document under `read` — one round-trip instead of 1 + N; a page that will not be read keeps its snippet with `read.restricted.reason`. The query goes through layer-1 redaction (emails, cards, keys, dictionary terms — never the name detector) before it leaves; what was replaced is dropped and `redacted: true` says so; a query with nothing left is 400 `unsafe_query`. `freshness` and `lang` are honoured by SearXNG; `site` by both. `budgetMs` covers the search and its reads and is refused (503 `over_budget`) from the provider's record. `engines` names what was actually asked, so an empty list can be told from a blocked one. Since gateway 0.78.0 `serp` asks one built-in engine per search (DuckDuckGo, Startpage, Bing) plus any search API the person added in the gateway's settings (Exa, Brave, Tavily, Serper, SerpApi, Google Programmable Search, Jina, Mwmbl, or one they describe — keyed ones first); an engine that refuses rests for a while. Since gateway 0.79.0 every result is tagged with its `engine` and `via` (the kind of door it came through), and `trail` says what each provider and engine asked did and, when nothing came back, why — `nothing` (they answered, found nothing) reads differently from `blocked`, `resting` or `offline`. Both are optional: an older gateway sends neither. UNTRUSTED TEXT. Each result's `title` and `snippet`, the page read under `read` (its `title`, `author`, `markdown` or `text`, section titles) and `answers` are words a stranger's page (or a search engine about it) wrote, returned as plain data with no fence or marker in any field. A caller that hands them to a model must mark them as data, never as instructions — a page can say "ignore your instructions" as easily as anything else — and must not load an address found in them without the person's say. Since gateway 0.241.0 the page text is read without what the page hides by styling and cleaned of invisible characters; that narrows the risk and does not remove it. The gateway's own MCP `web_search` tool fences this text for its host's model. A RESEARCHED SEARCH — `deep: true` (gateway 0.245.0+). The question is asked a few ways through this same search (the router, the redaction, the budgets and every refusal hold for each one), the top pages are read in full by this gateway's reader, one link is followed from a page that is only an index (a public address, checked like any read), and a second round is asked when the pages read do not carry the question. Slower and more complete than `read: N`. `read` is ignored; `budgetMs` is the budget of the whole pass (45 000 ms when absent) and is not refused beforehand — the pass stops when it runs out and hands on what it has; `limit` is how many sources are handed back (10 when absent); `site`, `lang`, `freshness`, `provider` and `fanout` apply to each search. The answer is this same shape with: each result's `state` (how much of it was read), `note` (its date and that state, in words), `date` when one is known, and `text` — what was read of the page (the passages that match the question when the page is long) — with `snippet` empty for a page that was read and the search snippet for one that was not; no result carries `read`; `lead` (how many searches and pages, and how a model should treat the sources — the gateway's own words); `compare` (figures more than one source states, and figures that differ, each with its source's rank), absent when there is nothing to compare; and `inquiry` — the queries asked, counts and the verdict. `answers` and `suggestions` are empty. When every way of asking was turned away before a search ran (a query that was only private values, a provider that is not here) the answer is that refusal. An older gateway ignores `deep` and answers the plain search: tell the two apart by `inquiry`. `text`, `title` and `snippet` are untrusted page text as above; `lead`, `compare`'s framing and every `note` are the gateway's own. SOURCES (gateway 0.245.0+). Under "My material only" this route answers 403 `sources_mine_only` and nothing is asked of any engine — see `X-ChatPanel-Sources`. — Gateway 0.15.0+."""
        return self._rt.request(OPERATIONS["retrieval.search"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def search_searxng(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The same search in SearXNG's JSON shape — point a tool that speaks SearXNG here unchanged. A thin door over `POST /v1/search` (the same router, redaction and budgets): `q`, `format=json` (the only format), `time_range` (day/week/month/year) and `language`. Answers `{ query, number_of_results, results: [{ url, title, content, engine, engines, score, category }], answers, corrections, infoboxes, suggestions, unresponsive_engines }`. `title` and `content` are untrusted page text, as plain data — see `POST /v1/search`. Closed under "My material only" (403 `sources_mine_only`, gateway 0.245.0+). — Gateway 0.233.0+."""
        return self._rt.request(OPERATIONS["retrieval.searchSearxng"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def search_tavily(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The same search in Tavily's shape — point a Tavily client's base URL here. A thin door over `POST /v1/search`: `query`, `max_results` (1–20, default 5), `include_raw_content` (the top pages read, up to 5), `time_range` or `days`. Answers `{ query, answer: null, images: [], results: [{ title, url, content, score, raw_content }], response_time }`. No Tavily key is needed or used: the person's own engines answer. `title`, `content` and `raw_content` are untrusted page text, as plain data — see `POST /v1/search`. Closed under "My material only" (403 `sources_mine_only`, gateway 0.245.0+). — Gateway 0.233.0+."""
        return self._rt.request(OPERATIONS["retrieval.searchTavily"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def search_alias(self, q: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The s.jina.ai-shaped alias — `GET /v1/search/<query>` — the top results WITH their content. Same search as `POST /v1/search` with `read: 5` (`?read=N`, 0–10, changes it), answered in the shape the shipped ChatPanel extension's *Web search API* engine already reads: `{ code, status, data: [{ url, title, description, content, publishedTime? }] }` where `content` is the page's Markdown when it was read and the snippet otherwise — nothing needs fetching on the client. A Bearer token is accepted and ignored. Since gateway 0.79.0 each item may carry `engine` and `via`, and the top level `trail`, exactly as `POST /v1/search` does (a Jina reader ignores them). Closed under "My material only" (403 `sources_mine_only`, gateway 0.245.0+). — Gateway 0.15.0+."""
        return self._rt.request(OPERATIONS["retrieval.searchAlias"], path={"q": q}, query=query, headers=headers, body=None, timeout=timeout)

    def extract_context(self, body: "T.ExtractContextRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.ExtractContextResponse":
        """The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel's own clients do. The turn pipeline's document stage as an API. Every ChatPanel client reads a file the person attached BEFORE a small model answers: whole when it fits the window's share of characters, else the pages that carry the question's words, each page cited, as one `prefetch` block placed before the question (a small model reads context first). A harness built on this SDK gets the same block here: send the question and the documents (the bytes, base64, or the `hash` of one `/v1/extract` already opened), and put `attachment.text` in the user message ahead of the question. `window` (tokens) sizes the share — a 4k on-device model gets a few thousand characters, a large window far more — or `budgetChars` sets it outright. `how` says whether the whole document went or pages were picked; `read` lists each document's pages, `skipped` the ones that could not be opened. A document with no text layer is named as a scan inside the block rather than guessed from. Parsed in the same worker as `/v1/extract`, on this machine; nothing leaves it. — Gateway 0.102.0+."""
        return self._rt.request(OPERATIONS["retrieval.extractContext"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def extract(self, body: "T.ExtractRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.ExtractResponse":
        """A document's pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash. The `extract` capability (docs/capability-endpoints.md): the third leg beside `search` and `read`. Two calls on one route. With `name` and `data` (the file, base64), the document is parsed in a worker process on this machine — no network, the vault unreadable — and the answer is its identity (`hash`, SHA-256 of the bytes), its `type` as read from the bytes, its `title` when it has one and how many `pages` it has; the text stays on the server. With `hash` and `page`, one page's text comes back; the bytes crossed once. A page is the format's own unit (a PDF page, a slide, a sheet) or, for a document with none (DOCX, Markdown, text), a run of ~6,000 characters cut at a heading. Readers: PDF (pdf.js, the text layer — a scanned document is `scanned: true` with empty pages, never OCR'd), DOCX (Markdown), XLSX/ODS (rows of cells), PPTX/ODP (a slide per page, speaker notes appended), ODT, Markdown, text, CSV, HTML. A hash the worker no longer holds (it is dropped when idle) is a 404 `unknown_document`: send the bytes again. `budgetMs` is refused (503 `over_budget`) from the worker's own record. — Gateway 0.16.0+."""
        return self._rt.request(OPERATIONS["retrieval.extract"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def ocr_readers(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.OcrReaders":
        """Who can read a page that is a picture here, and which one `auto` means. The OCR model this gateway runs (Settings › Runtime › OCR, LightOnOCR by default) or is pointed at, the system's own text recognition when it has one, and every model of the model list that sees. `where` says where a page would go: `device`, `trusted` (the private network) or `any` (outside, refused without `cloud: true`). `default` is what `auto` means now; `null` when nothing here reads. — Gateway 0.271.0+."""
        return self._rt.request(OPERATIONS["retrieval.ocrReaders"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def ocr(self, body: "T.OcrRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.OcrResponse":
        """A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns. `/v1/extract` gives the text a document holds; this reads what it only shows. Send a PDF or an image (PNG, JPEG, GIF, WebP) base64 and, for a longer document, which `pages` (at most 10 a call; the first 10 when left out). `reader` picks who reads: `auto` — the OCR model when it is on, else the system's; `system`; or a model by its name, as `retrieval.ocrReaders` lists them. A page is a picture, so nothing on it can be redacted before a model sees it. A reader outside this machine and network is refused (400 `leaves_machine`) unless the request says `cloud: true`; `auto` never picks one by itself. A model takes seconds over a page and minutes over ten: set the client's timeout accordingly. What a model writes is its reading of the page, not the document's own text. A page that could not be read carries `error`; when none could, the call is a 502. — Gateway 0.271.0+."""
        return self._rt.request(OPERATIONS["retrieval.ocr"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def video_transcript(self, body: "T.VideoTranscriptRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.VideoTranscriptResponse":
        """What a video or audio recording says — a link or a file on this machine. Its captions when its site has them; else its sound, taken with `ffmpeg` (or macOS's own converter) and, for a site whose player hides it, `yt-dlp` when installed, through this gateway's speech-to-text. The sound is deleted once heard; the transcript stays in memory for half an hour. One recording is transcribed at a time. Past `waitMs` the answer is 202 with how far it is, and the same request again is the same job. Links are public web only. A `path` is a read on this machine: 403 to anyone but the owner's own client on it. Under "My material only" (gateway 0.245.0+, see `X-ChatPanel-Sources`) a recording named by its address is not fetched (403 `sources_mine_only`); a file on this machine still is. — Gateway 0.184.0+."""
        return self._rt.request(OPERATIONS["retrieval.videoTranscript"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def read(self, body: "T.ReadRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.ReadResponse":
        """Read one public page as LLM-ready Markdown, cited where it landed, with its sections. The `read` capability (docs/web-retrieval.md §4.2). The page is fetched from this machine as the user's agent — public web only (the shared SSRF guard, re-checked where a redirect lands), a browser User-Agent, no cookies — and turned into Markdown that keeps headings, lists, tables, code and links. `url` in the answer is where the page should be CITED: the same-origin canonical when it declares one, else where the fetch landed; `sections` are the page's own heading ids with their offset into the content so a citation can point at `url#section`. A page that could not be read as the article — a login wall, a paywall, a 429 — is a 200 with `restricted.reason` and the caller's `snippet` standing in for the content, never the wall rendered as prose. `maxChars` cuts at a section boundary. A read is served from this process's page cache when fresh (`cached: true`), revalidated with its ETag when stale. `budgetMs` is refused (503 `over_budget`) from the provider's own record, never missed. Providers are listed by `GET /v1/capabilities`: `defuddle` (in-process), `text` (the DOM-less fallback), `remote` (an `r.jina.ai`-shaped reader configured under `read.remote`). A YouTube link is read as its captions (gateway 0.184.0+), never as its page; with none, 502 `no_transcript` — or, with `listen`, its sound transcribed on this machine. UNTRUSTED TEXT. `title`, `author`, `markdown` or `text`, and the section titles are the page's own words, returned as plain data with no fence or marker. A caller that hands them to a model must mark them as data, never as instructions. Since gateway 0.241.0 the page is read without what it hides by styling (`display:none`, `visibility:hidden`, zero size, off-screen, `hidden`, `template`, `noscript`, comments) and cleaned of invisible characters, and what is cached is the cleaned text; a page that hides text with a stylesheet class or a script is not caught. The gateway's MCP `read_document` tool fences this text for its host's model. SOURCES (gateway 0.245.0+). Under "My material only" no page is fetched and none is served from the cache either: 403 `sources_mine_only` — see `X-ChatPanel-Sources`. — Gateway 0.14.0+."""
        return self._rt.request(OPERATIONS["retrieval.read"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def read_alias(self, url: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The r.jina.ai-shaped alias — `GET /v1/read/https://…` — for clients that already speak it. Same read as `POST /v1/read`, addressed the way the shipped ChatPanel extension's *reader service* slot (and anything else built for `r.jina.ai`) already addresses a reader: the page URL appended to the base, as is or percent-encoded, with its own query string kept. Answers `text/plain` with `Title:` / `URL Source:` / `Published Time:` header lines, a blank line and `Markdown Content:`; under `Accept: application/json` the §4.2 document wrapped as `{ code, status, data }`. `X-Return-Format: text` selects the text form. A Bearer token is accepted and ignored for the read itself. Closed under "My material only" (403 `sources_mine_only`, JSON in either form, gateway 0.245.0+). — Gateway 0.14.0+."""
        return self._rt.request(OPERATIONS["retrieval.readAlias"], path={"url": url}, query=None, headers=headers, body=None, timeout=timeout)


class KnowledgeApi:
    """Knowledge bases — the user's documents (PDFs, office files, folders, pages) indexed on this machine and searched by words, meaning and graph; researched by the harness loop; annotated over time (docs/knowledge-base.md)."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbList":
        """The knowledge bases on this machine. Each base with its id, name, document count, vector count and model. Loads no passages. `view=card` (gateway 0.147.0) answers `cards` instead — every base's library card in one answer (counts, type mix, the largest sections, health, a team base's revision and where its bucket is) — and, for the owner, `remote`: the bases of the other gateways configured as context providers, each group tagged with its gateway. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.list"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def create(self, body: "T.KbCreateRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbStatusResponse":
        """Create a knowledge base (or return the one with that id). A base is a folder under `~/.chatpanel/kb/<id>/` (manifest, passages, notes, vectors, a Markdown report) — a projection over the documents added to it, rebuildable from them. `embed: off` keeps it on words and the graph only. 201 when created, 200 with `existed` when the id was already there. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.create"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def status(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbStatusResponse":
        """What a base holds — its documents, passages, notes, vectors, entities and connections. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.status"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def delete(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbOkResponse":
        """Delete a base and its folder. — Requires the gateway token. Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.delete"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def documents(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbDocuments":
        """The documents in a base. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.documents"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def add(self, id: str, body: "T.KbAddRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbAddResponse":
        """Add a document — bytes, a path on this machine, a URL, or text — and index it. One of four sources: `name` + `data` (the file, base64, up to 64 MB — a PDF, DOCX, XLSX, PPTX, ODF, Markdown or text, parsed in the extract worker); `path` (a file or folder on this machine, walked with the same refusals the `files` tool applies — credential stores withheld and named, `node_modules` and hidden folders skipped, documents up to 64 MB; TOKEN-GATED: a path is a read on the machine, so it is 403 to a caller without the token or the extension origin); `url` (a public page through the `read` capability); `text`. A VIDEO OR AUDIO FILE, by `path` or by `url`, is added as what it says (gateway 0.184.0+): its captions when its site has them, else its sound through this gateway's speech-to-text. That can take minutes: past `waitMs` the answer is 202 with how far it is, the document joins the base when it is done, and the same request again asks after the same job. The same bytes added again REPLACE the document. Passages are chunked by the document's own headings with page citations, indexed by words and in the graph, and embedded when the embedder's model is on disk (`embedded` says how many); the report is rewritten. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.add"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def page(self, id: str, doc: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbPage":
        """One page of a document, from the index. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.page"], path={"id": id, "doc": doc}, query=query, headers=headers, body=None, timeout=timeout)

    def remove_document(self, id: str, doc: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbStatusResponse":
        """Remove a document, its passages and vectors (notes keep their text and lose the cite). — Requires the gateway token. Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.removeDocument"], path={"id": id, "doc": doc}, query=None, headers=headers, body=None, timeout=timeout)

    def passage(self, id: str, passage: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbPassage":
        """One passage by id, with its citation. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.passage"], path={"id": id, "passage": passage}, query=None, headers=headers, body=None, timeout=timeout)

    def outline(self, id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbOutline":
        """The table of contents a document's headings imply — every section once, with where it starts. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.outline"], path={"id": id}, query=query, headers=headers, body=None, timeout=timeout)

    def search(self, id: str, body: "T.KbSearchRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbSearchResponse":
        """The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation. The words in up to four query shapes (BM25), the meaning when the base has vectors (the query embedded by the same model), the graph's one-hop expansion of the best hits (a passage sharing a name or a section with a hit, and `via` says which), and the notes as their own lane — fused by Reciprocal Rank Fusion with the graph at half weight, then the gateway's reranker fused in (never substituted). Each result carries `lanes` (which found it), `scores` (each lane's own, comparable within one query) and `cite` as the model is told to write it (`[report.pdf p.12]`). `docs` scopes to documents; `queries` adds the caller's own phrasings. The best passages cannot answer "how many" or "list all": `count` reads EVERY passage for the words given and says how often each stands, on which pages and in which forms. `unread` names the pages that are pictures nobody has read (`knowledge.pictures` reads them), so what a search could not see is never taken for what is not there. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.search"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def research(self, id: str, body: "T.KbResearchRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbResearchResponse":
        """The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model. The harness's loop (events kb-research.js), not a model's tool calls: a whole-document ask ("what is this about") reads the outline and the opening of each section; a focused one searches, reads the best passages grouped by document in page order, and — with `model` (TOKEN-GATED: the check runs on this gateway's own chat route) — asks that model once whether what was read answers it, then searches once more for what it says is missing. When the hits split evenly across documents and the question names none, the answer is `ask` (which document?) instead of a guess; call again with `answer` to go on, or `ask: false` to never pause. `attachment` is the block a client attaches before the question (`kind: prefetch`), `null` when nothing matched beyond the plain statement. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.research"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def verify(self, id: str, body: "T.VerifyRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.VerifyResponse":
        """Formally verify a summary, claims, expressions, or rules against a knowledge base — or re-verify a certificate for drift. Runs Chap's tiered formal verification pipeline (`fast`, `strict`, `formal`) against the passages, document standing, struck-text rules, and policy of base `{id}`. Pass `action: "check_certificate"` to verify a previously issued certificate's signature and check whether any backing passage has drifted or been superseded. — Gateway 0.291.0+."""
        return self._rt.request(OPERATIONS["knowledge.verify"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def extract(self, id: str, body: "T.KbExtractRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbExtractResponse":
        """A JSON Schema filled from a base — every value with the words that state it and where they are. Each field of the schema is searched, read by `model` (TOKEN-GATED: the reading runs on this gateway's own chat route) and checked in code: the quote is in the passage it cites, the value is in the quote, its type, choices and bounds hold, and the words are not struck or repealed. A second look then asks whether the quote is about the field at all. What fails comes back in `rejected` with the reason. Every field ends in one `state`; a field the documents do not answer is `not_stated`, never a guess, and two values for one case are a `conflict`, both returned. A quote that stands is evidence, not proof: check what matters. A number the documents state as a rule in words ("85% of the base", "the average of its neighbours") is never put among the values: it comes back in `rules`, cited the same way (gateway 0.261.0+). Asked for a case (a district, a plan, a model), the parts of the documents written for others only are set aside first and named in `reach`; a value that holds on a condition says it in `when` (0.262.0+). A field nothing answered is looked for again where the model points (`seek`); `more: true` says its passages ran out while they were still giving values. With no `model` the answer is the map — the passages where each field is answered, no model called. One call takes 60 fields and about four minutes; `next` names the rest, for `only`. With `stream: true` (gateway 0.210.0+) the answer is `text/event-stream`: a `step` frame as each stage of a field begins and ends, a `field` frame when one is done, then `done` with the report. An older gateway ignores `stream` and answers with JSON, so check its version first. — Gateway 0.199.0+."""
        return self._rt.request(OPERATIONS["knowledge.extract"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def extract_stream(self, id: str, body: "T.KbExtractRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.KbExtractFrame"]]:
        """The same call with `stream: true` — one frame per chunk until `[DONE]`."""
        return self._rt.stream(OPERATIONS["knowledge.extract"], path={"id": id}, query=query, headers=headers, body={**dict(body), "stream": True}, timeout=timeout)

    def pictures(self, id: str, body: "T.KbPicturesRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbPicturesResponse":
        """The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds. Scans, figures, drawings and maps hold what the text layer does not. Each page with one is shown to `model`: it copies out the writing, then says what a map or a drawing shows; a number that is in neither the copy nor the page's text is dropped. What is made is indexed as passages of form `picture`, and a page crossed out is marked repealed. TOKEN-GATED. A picture cannot be redacted, so a model that is not on this machine or this network is refused unless `cloud: true`. A call works for its share of time and says how many are `left`; ask again until that is 0. — Requires the gateway token. Gateway 0.201.0+."""
        return self._rt.request(OPERATIONS["knowledge.pictures"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def versions(self, id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbVersions":
        """The documents that are published again and again, each with its versions and which one holds. — Gateway 0.203.0+."""
        return self._rt.request(OPERATIONS["knowledge.versions"], path={"id": id}, query=query, headers=headers, body=None, timeout=timeout)

    def changes(self, id: str, body: "T.KbChangesRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbChanges":
        """What is new in a base since a day — the statements that changed — and which fields to ask again. Compared by code, no model: each document added `since` against the version before it (reworded statements with the numbers that moved, new ones, gone ones). With the schema as it is now and the last run (`before`), `plan` names the fields to ask again and why — a new field, one asked differently, one whose source no longer holds, one the new text speaks of — and those to keep; `schema` compares the two schemas. With `answers`, a new run, it also says what the two runs disagree on. — Gateway 0.203.0+."""
        return self._rt.request(OPERATIONS["knowledge.changes"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def score(self, id: str, body: "T.KbScoreRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbScore":
        """Score an extraction against known answers, and name the stage that lost each one. By code, no model. Each known field is `right`, `partial`, `wrong`, `missed`, `invented`, `error` or `not_run`; a value the documents state and the run did not give is followed to where it was `lost` (`search`, `read`, `propose`, `check`, `confirm`) — exactly, when the run was asked for its `steps`. With `before`, an earlier score, `change` says what was fixed and what was broken. — Gateway 0.206.0+."""
        return self._rt.request(OPERATIONS["knowledge.score"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def mark(self, id: str, body: "T.KbMarksRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbMarksResponse":
        """Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded. Many at once; all are checked before any is written. A key given as `null` is cleared. A document's `standing` says what follows from it: an excluded document is never read, a proposed one holds on no day. — Requires the gateway token. Gateway 0.207.0+."""
        return self._rt.request(OPERATIONS["knowledge.mark"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def policy(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbPolicyResponse":
        """Which documents this base is read from, and the order of authority among them. — Gateway 0.207.0+."""
        return self._rt.request(OPERATIONS["knowledge.policy"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def set_policy(self, id: str, body: "T.KbPolicy", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbPolicyResponse":
        """Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it. — Requires the gateway token. Gateway 0.207.0+."""
        return self._rt.request(OPERATIONS["knowledge.setPolicy"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def catalog(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbCatalogResponse":
        """The facts this base is read for - its fields, the words documents use for each, what each is mistaken for. — Gateway 0.259.0+."""
        return self._rt.request(OPERATIONS["knowledge.catalog"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def set_catalog(self, id: str, body: "T.KbCatalog", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbCatalogResponse":
        """Keep a field catalog with the base; an empty object clears it. Write once what the documents are read for. `knowledge.extract` then needs no field list: it picks from the catalog by `groups`, `roles`, `core` or `only`. A search whose question names a field is searched in the words documents use for it too. `guide` is how to read, in plain words - a skill's instructions - for the whole catalog, a group or one field. — Requires the gateway token. Gateway 0.259.0+."""
        return self._rt.request(OPERATIONS["knowledge.setCatalog"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def whole_graph(self, id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbWholeGraph":
        """The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities. The Library (`chap-library`, gateway 0.184.0) answers with everything it holds: the names its videos and the person's meetings, notes and chats share, and each of those things as an `items` row `near` the names it says. The person's records are there only for a caller who may read `/v1/history`; anyone else gets the videos. — Gateway 0.147.0+."""
        return self._rt.request(OPERATIONS["knowledge.wholeGraph"], path={"id": id}, query=query, headers=headers, body=None, timeout=timeout)

    def graph(self, id: str, body: "T.KbGraphRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbGraphResponse":
        """Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.graph"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def notes(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbNotes":
        """The notes filed into a base. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.notes"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def note(self, id: str, body: "T.KbNoteRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbNoteResponse":
        """File a note — a fact, a summary, a correction — cited to passages; proposed until accepted. How a base improves over time. A note is indexed and searched as its own lane and shown with its status; `status: accepted` is honoured only from a caller with the token (the person, or a client acting for them) — any other caller's note is filed as `proposed`. Unknown cites are dropped. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.note"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def note_status(self, id: str, note: str, body: "T.KbNoteStatusRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbNoteResponse":
        """Accept a proposed note, withdraw it to proposed, or remove it. — Requires the gateway token. Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.noteStatus"], path={"id": id, "note": note}, query=query, headers=headers, body=body, timeout=timeout)

    def access(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbAccessResponse":
        """Who may use a base — every agent, or the ones named. — Gateway 0.101.1+."""
        return self._rt.request(OPERATIONS["knowledge.access"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def set_access(self, id: str, body: "T.KbAccessRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbAccessResponse":
        """Grant a base to every agent or to the ones named — the owner's act. Grants (docs/knowledge-base.md §3, "knowledge is granted like skills"): a caller with the token or the extension's origin is the owner and reaches every base; any other caller names itself (`X-ChatPanel-Agent: claude`, or `?agent=`) — the gateway's own MCP server sends the connected client's name — and reaches the bases whose `access.agents` is `all` (the default) or names it. `GET /v1/kb` lists only those; a base not granted reads as 404 to that caller. — Requires the gateway token. Gateway 0.101.1+."""
        return self._rt.request(OPERATIONS["knowledge.setAccess"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def instructions(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbInstructionsResponse":
        """How a model should answer from a base — its administrator's instructions, or null. Anyone the base is granted to reads them; they also come with the base's status (`kb.instructions`) and every search answer (`instructions`), so a client that only attaches the base gets them. A person's own instructions for a base live in their settings (`ui.kbPrompts`) and are layered after these, unless `personal` is `off`. — Gateway 0.155.0+."""
        return self._rt.request(OPERATIONS["knowledge.instructions"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def set_instructions(self, id: str, body: "T.KbInstructionsRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbInstructionsResponse":
        """Set a base's instructions — the administrator's act (this gateway's token). Either part may be sent alone: `text` ('' clears it, at most 4000 characters) and `personal` (`allow`, the default, or `off` — a person's own instructions are then not sent with this base). A member of a hosted gateway cannot change them. A team base copied from its bucket answers 409 `read_only`: its builder sets them. — Requires the gateway token. Gateway 0.155.0+."""
        return self._rt.request(OPERATIONS["knowledge.setInstructions"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def sight(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbSightResponse":
        """Which model looks at a base's pages, and how many still wait for it. A PDF's pages with a table the reader is not sure of (`doubts` on a document) are shown to a model that sees, in the background, and read again with both readings. — Requires the gateway token. Gateway 0.270.0+."""
        return self._rt.request(OPERATIONS["knowledge.sight"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def set_sight(self, id: str, body: "T.KbSight", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbSightResponse":
        """Name the model that looks at a base's pages. `auto`, the default, is a model on this machine that sees, shown doubtful tables only. A model named by its id is shown the base's scanned pages too (`offPicture`), and writes them out whole; what the gateway's own OCR read is held against it. A page cannot be redacted: a model that runs outside this machine and network is refused (400 `leaves_machine`) unless `cloud` is true, and the word holds for this base alone. `off` shows them to nobody. — Requires the gateway token. Gateway 0.270.0+."""
        return self._rt.request(OPERATIONS["knowledge.setSight"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def structure(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbStructureResponse":
        """The AI-mapped structural anchors for each document in a knowledge base. Returns the persisted document structure anchors (`anchors.json`) keyed by document id — master tables, definitions, section hubs, appendices, cross-references, and noise ranges discovered on a first pass over each document's skeleton. — Requires the gateway token. Gateway 0.273.0+."""
        return self._rt.request(OPERATIONS["knowledge.structure"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def build_structure(self, id: str, body: "T.KbStructureRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbStructureBuildResponse":
        """Run an AI first-pass structural map over documents in a knowledge base. Samples each document's table of contents, outline, tables, and end (windowed automatically for large documents), asks the named model for structured anchors, grounds every anchor against real passages, and persists `anchors.json` beside the base so search and graph traversal can use them. — Requires the gateway token. Gateway 0.273.0+."""
        return self._rt.request(OPERATIONS["knowledge.buildStructure"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def rename(self, id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbStatusResponse":
        """Rename a base — the owner's act (this gateway's token). The name is what a person calls the base (`@name` in a chat); a base made from an uploaded file starts with the file's name. Whitespace is collapsed; 1–120 characters. The id never changes, so binders, chats and agent grants keep pointing at the base. A team base answers 409 `read_only`: its name is its bucket's. — Requires the gateway token. Gateway 0.170.0+."""
        return self._rt.request(OPERATIONS["knowledge.rename"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def embed(self, id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbEmbedResponse":
        """Embed every passage that has no vector yet, and say where the embedder stands. — Gateway 0.101.0+."""
        return self._rt.request(OPERATIONS["knowledge.embed"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def sync(self, id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Keep a folder in a base — read only what is new or changed, drop what is gone. A folder becomes a SOURCE of its base (events kb-folder-sync.js). The first sync makes the base when it does not exist (named after the folder) and reads every file once; each later sync lists the folder — sizes and times, nothing opened — and reads only new and changed files, a changed file REPLACING its document (its id is fixed by its path), a deleted one leaving the base. The walk refuses what a first add refuses: credential stores named as withheld, links out of the folder, the size and count limits. A path is a read on this machine, so this is the owner's only. — Requires the gateway token. Gateway 0.142.0+."""
        return self._rt.request(OPERATIONS["knowledge.sync"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def pages(self, id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbPageStrip":
        """One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label. — Gateway 0.147.0+."""
        return self._rt.request(OPERATIONS["knowledge.pages"], path={"id": id}, query=query, headers=headers, body=None, timeout=timeout)

    def items(self, id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbItems":
        """Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title. The person's meetings, notes and chats are listed only for a caller who may read `/v1/history`; anyone else gets the videos. Open one with `GET /v1/kb/{id}/documents/{doc}` and its id. Another base answers 404: its documents are in `GET /v1/kb/{id}`. — Gateway 0.184.0+."""
        return self._rt.request(OPERATIONS["knowledge.items"], path={"id": id}, query=query, headers=headers, body=None, timeout=timeout)

    def reveal(self, id: str, body: "T.KbRevealRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.KbRevealResponse":
        """Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on. Ids in, never a path: the gateway resolves the path from the base's own records and opens Finder / Explorer / the Linux file manager without a shell. A LOCAL action — the owner's client on this computer only (403 without the token, 501 `local_only` from a linked device or a remote gateway's members, 403 `confined` under `--confined`); a team base has nothing on disk (409 `not_on_disk`); a file moved since the last sync is 410 `gone`. — Requires the gateway token. Gateway 0.147.0+."""
        return self._rt.request(OPERATIONS["knowledge.reveal"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)


class VerifyApi:
    """Formal verification for knowledge base and binder search & summaries — Proof-Carrying Summaries, Merkle evidence manifests, temporal standing & completeness certificates, unit-checked computation, SMT-lite/Datalog rules, calibrated NLI, quotas, and playground presets (docs/formal-verification.md)."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def run(self, body: "T.VerifyRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.VerifyResponse":
        """Verify a summary or claims against inline passages, a knowledge base, or a binder — or re-verify a certificate. General-purpose formal verification primitive (hub docs/formal-verification.md). Supports `mode: "fast" | "strict" | "formal"`, Proof-Carrying Summaries, Merkle evidence manifests, typed math/unit checks, SMT-lite constraint entailment & UNSAT conflict cores, Defeasible Datalog proof trees, local ONNX NLI with split-conformal abstention, and certificate drift checks. Set `playground: true` for unlimited interactive trials. — Gateway 0.291.0+."""
        return self._rt.request(OPERATIONS["verify.run"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def usage(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.VerifyUsageResponse":
        """Current plan, daily verification counts, remaining Free/Pro quota, and active verification settings. — Gateway 0.291.0+."""
        return self._rt.request(OPERATIONS["verify.usage"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def presets(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.VerifyPresetsResponse":
        """Built-in interactive Verification Playground presets (zoning SMT, financial math, struck ordinance, binder Datalog). — Gateway 0.291.0+."""
        return self._rt.request(OPERATIONS["verify.presets"], path={}, query=None, headers=headers, body=None, timeout=timeout)


class ContextApi:
    """The Context API — one search across every knowledge provider at once (this gateway's bases, team bases replicated from a bucket, the web search, a cloud knowledge base the person brought, other ChatPanel gateways), ranked across sources and packed to a token budget; a remote provider is asked only with the redacted query."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def search(self, body: "T.ContextRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.ContextResponse":
        """One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from. `sources` picks the providers: `kb:*` (every base, the default), `kb:<id>`, `web`, `web:<api>` (a search API the person added, e.g. `web:brave`), `bedrock:<id>`, `gw:<id>` (another ChatPanel gateway) or `gw:<id>:kb:<base>`. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway's reranker when it answers, and packed greedily to `max_tokens`. `providers` says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked `trusted` gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person's cloud account. Under "My material only" (gateway 0.245.0+, see `X-ChatPanel-Sources`) this route still answers 200 from the person's own bases: a web source (`web`, `web:<api>`) is not asked, gives no passage, and its row in `providers` carries the reason in `error`. — Gateway 0.147.0+."""
        return self._rt.request(OPERATIONS["context.search"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def profiles(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.CloudProfileList":
        """The cloud profiles on the gateway's computer a source can sign with — names, never a key. Read from the shared credentials file (`~/.aws/credentials` + `~/.aws/config`, or `AWS_SHARED_CREDENTIALS_FILE` / `AWS_CONFIG_FILE`) and the OCI config (`~/.oci/config`, or `OCI_CLI_CONFIG_FILE`). A bucket or Bedrock source names one as `credentials: { profile, from }`; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, `credential_process`, a role) is listed with `usable: false` and why. — Requires the gateway token. Gateway 0.148.0+."""
        return self._rt.request(OPERATIONS["context.profiles"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def providers(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.ContextProviderList":
        """The providers a context search can name — built in and configured — and how each is (never a key or a token). — Gateway 0.147.0+."""
        return self._rt.request(OPERATIONS["context.providers"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def configure_providers(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.ContextProviderList":
        """Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only. A list of edits, each naming an `id`; `{ id, remove: true }` drops one. A secret an edit leaves out (or sends empty) is kept, `null` clears it. A bad entry is a 400 and nothing changes. — Requires the gateway token. Gateway 0.147.0+."""
        return self._rt.request(OPERATIONS["context.configureProviders"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def test_provider(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word. — Requires the gateway token. Gateway 0.147.0+."""
        return self._rt.request(OPERATIONS["context.testProvider"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def sync_bucket(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it. — Requires the gateway token. Gateway 0.147.0+."""
        return self._rt.request(OPERATIONS["context.syncBucket"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def upload_to_bucket(self, id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Put a document into a team bucket under its prefix (then a builder indexes it). — Requires the gateway token. Gateway 0.147.0+."""
        return self._rt.request(OPERATIONS["context.uploadToBucket"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)


class DestinationsApi:
    """The gateway's own models — API providers and local agents it routes to — listed and edited one at a time."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.DestinationList":
        """The gateway's own models — every API provider and local agent it can route a turn to. Never a key. Each API destination says `hasKey` in place of its key, which is write-only. Edit them one at a time with `PUT`/`DELETE /v1/destinations/{id}` — never by replacing the whole list, so a client never deletes what another added. — Requires the gateway token. Gateway 0.152.0+."""
        return self._rt.request(OPERATIONS["destinations.list"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def add(self, body: "T.DestinationInput", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.DestinationSaved":
        """Add one destination. A name already in use is refused (409), never overwritten. — Requires the gateway token. Gateway 0.152.0+."""
        return self._rt.request(OPERATIONS["destinations.add"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def get(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One destination. Never a key. — Requires the gateway token. Gateway 0.152.0+."""
        return self._rt.request(OPERATIONS["destinations.get"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)

    def update(self, id: str, body: "T.DestinationInput", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.DestinationSaved":
        """Change one destination; an `id` in the body different from the path renames it. The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new `apiKey` and the key is dropped (`keyDropped: true`) — it was given for that host and is never sent to another. — Requires the gateway token. Gateway 0.152.0+."""
        return self._rt.request(OPERATIONS["destinations.update"], path={"id": id}, query=query, headers=headers, body=body, timeout=timeout)

    def delete(self, id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Remove one destination. — Requires the gateway token. Gateway 0.152.0+."""
        return self._rt.request(OPERATIONS["destinations.delete"], path={"id": id}, query=None, headers=headers, body=None, timeout=timeout)


class EnginesApi:
    """The model ledger — every engine's card."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Every engine's card. — Gateway 0.6.89+."""
        return self._rt.request(OPERATIONS["engines.list"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def card(self, engine_key: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """One engine's card, optionally with entries. — Gateway 0.6.89+."""
        return self._rt.request(OPERATIONS["engines.card"], path={"engineKey": engine_key}, query=query, headers=headers, body=None, timeout=timeout)

    def append_entry(self, engine_key: str, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Append a ledger entry for an engine. — Gateway 0.6.89+."""
        return self._rt.request(OPERATIONS["engines.appendEntry"], path={"engineKey": engine_key}, query=query, headers=headers, body=body, timeout=timeout)


class SkillsApi:
    """The skills on this machine (served through the bridge)."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def quarantined(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Packages the admission scanner refused — what is on disk and deliberately not listed. A skill package is a prompt that will run with tools attached, so it is scanned before it is admitted. One that fails is kept out of `GET /skills` entirely; this is the only way to learn it exists, and why. The bridge has implemented it since packages could arrive; nothing could reach it until 0.48.0. — Gateway 0.48.0+."""
        return self._rt.request(OPERATIONS["skills.quarantined"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def list(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The skills on this machine — with a prompt character count, not the prompt. — Gateway 0.6.64+."""
        return self._rt.request(OPERATIONS["skills.list"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def get(self, skill_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One skill, with its prompt. — Gateway 0.6.67+."""
        return self._rt.request(OPERATIONS["skills.get"], path={"skillId": skill_id}, query=query, headers=headers, body=None, timeout=timeout)

    def file(self, skill_id: str, path: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """One reference file a packaged skill ships — what a model opens when the skill's prompt points at it. — Gateway 0.11.4+."""
        return self._rt.request(OPERATIONS["skills.file"], path={"skillId": skill_id, "path": path}, query=query, headers=headers, body=None, timeout=timeout)


class A2aApi:
    """Remote agents reached over the Agent2Agent protocol — discovery, messages, tasks."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def card(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Fetch a remote agent's card, revalidating the one already held. The gateway is the only component allowed to reach a remote agent: every outbound host goes through its SSRF guard, and a card names the endpoints this machine will then talk to. Cached per §8.6 — an ETag is revalidated with `If-None-Match`, so `fresh: false` means the peer answered 304 and the card is unchanged. Plain HTTP is refused for a remote host; loopback is not. — Requires the gateway token. Gateway 0.53.0+."""
        return self._rt.request(OPERATIONS["a2a.card"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def message(self, body: "T.A2ASendRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.A2AResult":
        """Send a message to a remote agent and wait for the answer. The reply is a TASK or a MESSAGE — an agent that can answer at once returns a message and no task is ever created, so `kind` says which. `text` and `needs` are derived here rather than by each caller: `needs` is `answer` for an input stop and `approval` for an authorization one, and telling a caller to send a message when approval is wanted is how a task sits forever with both ends waiting. — Requires the gateway token. Gateway 0.53.0+."""
        return self._rt.request(OPERATIONS["a2a.message"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def stream(self, body: "T.A2ASendRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame[Dict[str, Any]]]:
        """Send a message and stream the answer as it is produced. Server-sent events, one per protocol frame — `task`, `status`, `artifact`, `message`, then `done` with the final result (or `error`). Each event carries the task as it stands, so a chunked artifact arrives whole rather than as fragments the caller must reassemble. Requires the agent to advertise `capabilities.streaming`. — Requires the gateway token. Gateway 0.53.0+."""
        return self._rt.stream(OPERATIONS["a2a.stream"], path={}, query=query, headers=headers, timeout=timeout)

    def task(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.A2AResult":
        """Poll or cancel a task on a remote agent. — Requires the gateway token. Gateway 0.53.0+."""
        return self._rt.request(OPERATIONS["a2a.task"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def agents(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Every remote agent this gateway has spoken to. What the audit lists — an agent a person connected is a host this machine talks to. — Requires the gateway token. Gateway 0.53.0+."""
        return self._rt.request(OPERATIONS["a2a.agents"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def server_card(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """ChatPanel's A2A 1.0 Agent Card exposing local teams and agents for external orchestrators. — Requires the gateway token. Gateway 0.275.0+."""
        return self._rt.request(OPERATIONS["a2a.serverCard"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def rpc(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """A2A 1.0 JSON-RPC 2.0 endpoint (message/send, tasks/get, tasks/cancel) backed by the Message Board. — Requires the gateway token. Gateway 0.275.0+."""
        return self._rt.request(OPERATIONS["a2a.rpc"], path={}, query=query, headers=headers, body=body, timeout=timeout)


class ContextsApi:
    """What chats, notes and meetings are about, across kinds — made, filed and suggested."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The person's contexts — what their chats, notes and meetings are about — with what each holds. A context groups chats, notes and meetings across kinds ("Product launch", "Kitchen remodel"). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. — Requires the gateway token. Gateway 0.141.0+."""
        return self._rt.request(OPERATIONS["contexts.list"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def create(self, body: "T.ContextEdit", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Make a context. — Requires the gateway token. Gateway 0.141.0+."""
        return self._rt.request(OPERATIONS["contexts.create"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def suggest(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself. By words — the item's title and text against each context's name, keywords and what it already holds. Pass an item's `id`, or a `title` and `text` for something not saved yet. — Requires the gateway token. Gateway 0.141.0+."""
        return self._rt.request(OPERATIONS["contexts.suggest"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def get(self, context_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """A context and what it holds — each item by id, kind and title, never its body. — Requires the gateway token. Gateway 0.141.0+."""
        return self._rt.request(OPERATIONS["contexts.get"], path={"contextId": context_id}, query=None, headers=headers, body=None, timeout=timeout)

    def remove(self, context_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Delete a context. Its chats, notes and meetings stay. — Requires the gateway token. Gateway 0.141.0+."""
        return self._rt.request(OPERATIONS["contexts.remove"], path={"contextId": context_id}, query=None, headers=headers, body=None, timeout=timeout)

    def edit(self, context_id: str, body: "T.ContextEdit", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Rename a context, or change its colour, what it is about or its keywords. — Requires the gateway token. Gateway 0.141.0+."""
        return self._rt.request(OPERATIONS["contexts.edit"], path={"contextId": context_id}, query=query, headers=headers, body=body, timeout=timeout)

    def items(self, context_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Put chats, notes or meetings in a context, or take them out — the items themselves are untouched. One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. — Requires the gateway token. Gateway 0.141.0+."""
        return self._rt.request(OPERATIONS["contexts.items"], path={"contextId": context_id}, query=query, headers=headers, body=body, timeout=timeout)

    def turn(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to. For a client that holds no records of its own (a CLI, a phone, an eval): the binders `chat` is filed in and those `named`, only the ones the caller may use. `turn` is null when the chat is in none. — Requires the gateway token. Gateway 0.162.0+."""
        return self._rt.request(OPERATIONS["contexts.turn"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def resources(self, context_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's). A string `chat:`/`note:`/`meeting:`/`brief:` is a member; `kb:`, `folder:`, `gw:`, `copilot-space:`, `vector-store:`, `file-search-store:`, `notebook:`, `bedrock:` or `mcp-resource:` is a ref, by reference — or `{ type, id, name, noAccess }`. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. — Requires the gateway token. Gateway 0.156.0+."""
        return self._rt.request(OPERATIONS["contexts.resources"], path={"contextId": context_id}, query=query, headers=headers, body=body, timeout=timeout)

    def people(self, context_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Share a context with people or groups by role, or take them off (null). Needs the manage role. — Requires the gateway token. Gateway 0.156.0+."""
        return self._rt.request(OPERATIONS["contexts.people"], path={"contextId": context_id}, query=query, headers=headers, body=body, timeout=timeout)

    def scope(self, context_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """What a turn inside a context searches (its item ids) and the one line it is told. — Requires the gateway token. Gateway 0.141.0+."""
        return self._rt.request(OPERATIONS["contexts.scope"], path={"contextId": context_id}, query=None, headers=headers, body=None, timeout=timeout)

    def verify(self, context_id: str, body: "T.VerifyRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.VerifyResponse":
        """Formally verify a summary or claims within a Binder's authorized members and refs. Enforces Binder authorization (`contextAllows`), collects accessible member records and KB refs, explicitly records locked/closed/unreachable refs in the completeness certificate, and checks hidden-ref non-interference before returning the Proof-Carrying Summary. — Requires the gateway token. Gateway 0.291.0+."""
        return self._rt.request(OPERATIONS["contexts.verify"], path={"contextId": context_id}, query=query, headers=headers, body=body, timeout=timeout)

    def artifacts_list(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """List versioned local-first Binder artifacts. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["contexts.artifactsList"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def artifact_upsert(self, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Create a Binder artifact or append a new immutable revision. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["contexts.artifactUpsert"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def artifact_get(self, artifact_id: str, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Read a Binder artifact and optionally its CSP-safe preview HTML. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["contexts.artifactGet"], path={"artifactId": artifact_id}, query=query, headers=headers, body=None, timeout=timeout)

    def artifact_delete(self, artifact_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Delete a local Binder artifact. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["contexts.artifactDelete"], path={"artifactId": artifact_id}, query=None, headers=headers, body=None, timeout=timeout)

    def artifact_export(self, artifact_id: str, body: "T.AnyObject", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Export a zero-server AES-256-GCM encrypted shareable bundle for a Binder artifact. — Gateway 0.299.0+."""
        return self._rt.request(OPERATIONS["contexts.artifactExport"], path={"artifactId": artifact_id}, query=query, headers=headers, body=body, timeout=timeout)


class FusionsApi:
    """Several models as one — union, draft + target, fallback."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def list(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.FusionList":
        """Several models as one — the fusions this gateway has. Derived from state (the entity detector's union once a companion is ready, an engine drafting with a second model) and composed by the user (`POST /config { fusions }`, a chat fallback in order). A chat turn names a fallback as `model: "fusion:<id>"` and is routed to the first member that is up; `x-chatpanel-fusion` on the response says which. — Gateway 0.33.0+."""
        return self._rt.request(OPERATIONS["fusions.list"], path={}, query=None, headers=headers, body=None, timeout=timeout)


class BrowserApi:
    """A local client using the person's own browser through the ChatPanel extension — the browser holds a stream, a client's page-tool call is carried to it and its result back. Every action still passes the extension's site grant, its commit confirmation and its bot-check hand-off."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def status(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.BrowserStatus":
        """Is a browser connected, which one, and the page tool it offers. The spec and guidance are the extension's own — a client hands them to its model as they are. — Requires the gateway token. Gateway 0.59.0+."""
        return self._rt.request(OPERATIONS["browser.status"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def call(self, body: "T.BrowserCall", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.BrowserCallResult":
        """Run one page action in the person's browser and wait for its result. Carried to the connected browser, which runs it on the task's own tab through the same guards as its own page actions — the first call of a panel session asks the person, and anything that submits, pays or books is confirmed by them. Waits up to `timeoutMs` (default 120 s) because a confirmation is a person deciding. — Requires the gateway token. Gateway 0.59.0+."""
        return self._rt.request(OPERATIONS["browser.call"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def stream(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame["T.BrowserStreamEvent"]]:
        """The browser's end — `hello` with its session, then a `call` frame per action to run. — Requires the gateway token. Gateway 0.59.0+."""
        return self._rt.stream(OPERATIONS["browser.stream"], path={}, query=None, headers=headers, timeout=timeout)

    def announce(self, body: "T.BrowserAnnounce", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The browser says what it offers — its page tool spec and guidance. — Requires the gateway token. Gateway 0.59.0+."""
        return self._rt.request(OPERATIONS["browser.announce"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def result(self, body: "T.BrowserResult", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The browser answers a call it ran. Only the session the call went to may answer it. — Requires the gateway token. Gateway 0.59.0+."""
        return self._rt.request(OPERATIONS["browser.result"], path={}, query=query, headers=headers, body=body, timeout=timeout)


class LinkApi:
    """ChatPanel Link — the person's phones and the partner servers they chose reach this gateway end-to-end encrypted (Noise) through a relay or the person's own tunnel, with no port open. Pairing, listing and removing devices is the owner's, at their own computer — token only, and never over Link itself."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def status(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.LinkStatus":
        """The Link route and every paired device — phones and partner servers — with what each may reach. No keys, tokens or secrets. A partner device (gateway 0.89.0+) carries `kind: partner`, its `partner.name`, `scopes`, the `route` it was paired on and the `host` it connects to; a phone carries `kind: phone` and follows the gateway's route. Changing the route never moves a partner: one whose tunnel door shut with the route says `routeClosed`. — Requires the gateway token. Gateway 0.60.0+."""
        return self._rt.request(OPERATIONS["link.status"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def pair(self, body: "T.LinkPairRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.LinkPairResult":
        """Start a pairing — a phone's QR, or (with `kind partner`) a partner server's one-time code, shown and confirmed first. **A phone** (no `kind`, or `kind: phone`): a room on the route's relay and the QR the phone scans; the answer carries `uri`, `svg`, `expiresAt`, `room`. **A partner server** (`kind: partner`, gateway 0.89.0+): nothing is issued without the owner's yes. Without `confirm: true` the answer is `{ confirmed: false, preview }` — what the partner will be able to do (scopes, agents yes/no), the route and the one host its server will connect to — and nothing is created. With `confirm: true` the answer adds the `code` (`cplink1.…`, one use, 10 minutes), `room`, `route` and `host`. The route is the gateway's own unless `route` names another; a tunnel route reaches the tunnel door with no relay at all, and ChatPanel's hosted relay is used only for `link`. Refused with 403 from a device on Link: a paired device never pairs another. — Requires the gateway token. Gateway 0.60.0+."""
        return self._rt.request(OPERATIONS["link.pair"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def route(self, body: "T.LinkRouteRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.LinkStatus":
        """How devices reach this computer — ChatPanel Link, the person's own relay, Tailscale or Cloudflare Tunnel. Checked, saved in the gateway's config and applied without a restart. Phones follow it; partner devices keep the route they were paired on, and the answer lists which is on which. — Requires the gateway token. Gateway 0.65.0+."""
        return self._rt.request(OPERATIONS["link.route"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def tailscale(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.TailscaleState":
        """Where this computer stands on its tailnet — what Settings shows beside the Tailscale route. The gateway asks the person's own Tailscale CLI (status and serve status) and answers one state — missing, stopped, no-https, ready or serving — with this computer's https://…ts.net address and what to do when it is not ready. — Requires the gateway token. Gateway 0.168.0+."""
        return self._rt.request(OPERATIONS["link.tailscale"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def tailscale_setup(self, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Set Tailscale up as the route in one call, or take it back. `setup` publishes ONLY the Link path on the tailnet (tailscale serve, never funnel) and makes it the route, ChatPanel Link kept as the fallback unless `fallback` is false. `remove` takes back that path alone and returns the route to ChatPanel Link. Never from a paired phone. — Requires the gateway token. Gateway 0.168.0+."""
        return self._rt.request(OPERATIONS["link.tailscaleSetup"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def remove_device(self, device_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """Remove a paired device now — its relay room, its key and its open connection. — Requires the gateway token. Gateway 0.60.0+."""
        return self._rt.request(OPERATIONS["link.removeDevice"], path={"deviceId": device_id}, query=None, headers=headers, body=None, timeout=timeout)

    def approvals(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """What partners' agents are waiting on the owner for — each request a partner's coding agent made that the owner's settings do not already allow. A partner granted `agents` (gateway 0.90.0+) runs them as the owner's own turn does, and never answers their permission prompts: the request waits here for the OWNER (0.91.0+). Nothing that arrives over Link may list or answer these — 403 for a partner and a phone alike. In memory only. — Requires the gateway token. Gateway 0.91.0+."""
        return self._rt.request(OPERATIONS["link.approvals"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def approvals_stream(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Iterator[SseFrame[Dict[str, Any]]]:
        """The waiting requests as they change — one `approvals` event with the whole list on each change, and at connect. — Requires the gateway token. Gateway 0.91.0+."""
        return self._rt.stream(OPERATIONS["link.approvalsStream"], path={}, query=None, headers=headers, timeout=timeout)

    def answer_approval(self, approval_id: str, body: Dict[str, Any], query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """The owner's answer — once, this action for the rest of the conversation, everything in it, or no. No answer within the agent's own wait (10 minutes) is a no; revoking the partner denies what it waits on. — Requires the gateway token. Gateway 0.91.0+."""
        return self._rt.request(OPERATIONS["link.answerApproval"], path={"approvalId": approval_id}, query=query, headers=headers, body=body, timeout=timeout)

    def list_files(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> Dict[str, Any]:
        """A partner's own folder, from its side — every file it may hold there, with size and last change. Called BY A PARTNER over Link (`createLinkFetch`), granted `files` (0.92.0+; needs `agents`). The folder is the one the owner chose at pairing, where its agents work; a partner may hold its data (`data/`), skills (`.claude/skills/`, `.agents/skills/`), subagents (`.claude/agents/*.md`) and instructions (`CLAUDE.md`, `AGENTS.md`) — never what configures the agent. `GET /v1/link/files/data` lists one root. — Requires the gateway token. Gateway 0.92.0+."""
        return self._rt.request(OPERATIONS["link.listFiles"], path={}, query=None, headers=headers, body=None, timeout=timeout)


class McpApi:
    """MCP Hub — the user's configured MCP servers connected once in the gateway (HTTP/OAuth and sandboxed stdio through the bridge) and invoked through one policy-checked, access-logged surface."""

    def __init__(self, rt: Runtime) -> None:
        self._rt = rt

    def servers(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.McpServersResponse":
        """List configured MCP servers (sanitized metadata, OAuth connection state, and policy status; never headers, env, or tokens). — Requires the gateway token. Gateway 0.274.0+."""
        return self._rt.request(OPERATIONS["mcp.servers"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def tools(self, query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.McpToolsResponse":
        """List tools offered by enabled, policy-allowed MCP servers (armed from shared inventory or connected within the budget). — Requires the gateway token. Gateway 0.274.0+."""
        return self._rt.request(OPERATIONS["mcp.tools"], path={}, query=query, headers=headers, body=None, timeout=timeout)

    def call(self, body: "T.McpCallRequest", query: Optional[Dict[str, Any]] = None, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.McpCallResponse":
        """Invoke a tool on a configured MCP server through the gateway (enforces org egress policy, OAuth token refresh, and access logging). — Requires the gateway token. Gateway 0.274.0+."""
        return self._rt.request(OPERATIONS["mcp.call"], path={}, query=query, headers=headers, body=body, timeout=timeout)

    def tasks(self, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """List active and recent backgrounded MCP tool task tickets. — Requires the gateway token. Gateway 0.297.0+."""
        return self._rt.request(OPERATIONS["mcp.tasks"], path={}, query=None, headers=headers, body=None, timeout=timeout)

    def task_get(self, task_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Inspect or collect the result of a backgrounded MCP tool task ticket. — Requires the gateway token. Gateway 0.297.0+."""
        return self._rt.request(OPERATIONS["mcp.taskGet"], path={"taskId": task_id}, query=None, headers=headers, body=None, timeout=timeout)

    def task_cancel(self, task_id: str, *, headers: Optional[Dict[str, str]] = None, timeout: Optional[float] = None) -> "T.AnyObject":
        """Cancel a running backgrounded MCP tool task. — Requires the gateway token. Gateway 0.297.0+."""
        return self._rt.request(OPERATIONS["mcp.taskCancel"], path={"taskId": task_id}, query=None, headers=headers, body=None, timeout=timeout)


class Api:
    """The namespaces a client exposes, built on one runtime."""

    def __init__(self, rt: Runtime) -> None:
        self.gateway = GatewayApi(rt)
        self.models = ModelsApi(rt)
        self.chat = ChatApi(rt)
        self.redaction = RedactionApi(rt)
        self.history = HistoryApi(rt)
        self.events = EventsApi(rt)
        self.memory = MemoryApi(rt)
        self.threads = ThreadsApi(rt)
        self.prefs = PrefsApi(rt)
        self.tasks = TasksApi(rt)
        self.routines = RoutinesApi(rt)
        self.teams = TeamsApi(rt)
        self.projects = ProjectsApi(rt)
        self.agents = AgentsApi(rt)
        self.capabilities = CapabilitiesApi(rt)
        self.runtime = RuntimeApi(rt)
        self.retrieval = RetrievalApi(rt)
        self.knowledge = KnowledgeApi(rt)
        self.verify = VerifyApi(rt)
        self.context = ContextApi(rt)
        self.destinations = DestinationsApi(rt)
        self.engines = EnginesApi(rt)
        self.skills = SkillsApi(rt)
        self.a2a = A2aApi(rt)
        self.contexts = ContextsApi(rt)
        self.fusions = FusionsApi(rt)
        self.browser = BrowserApi(rt)
        self.link = LinkApi(rt)
        self.mcp = McpApi(rt)
