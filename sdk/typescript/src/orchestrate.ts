// High-level ergonomic multi-agent orchestration helpers over the generated `teams` API.
//
// Lets any third-party app, CLI, web UI, or bot launch a gateway-hosted multi-agent run,
// stream typed high-level board events, handle human-in-the-loop asks, fetch pre-folded UI
// views with numbered citations, extract board/thread chat context, and converse directly in
// any thread without reimplementing the client harness.

import type { buildApi } from './api.generated.js';
import type { RequestOptions, SseFrame } from './runtime.js';

export type TeamsApi = ReturnType<typeof buildApi>['teams'];

export interface BoardAskEvent {
  type: 'ask';
  seq?: number;
  at?: number;
  threadId: string;
  postId?: string;
  by: string;
  question: string;
  options: string[];
  raw: Record<string, unknown>;
}

export interface BoardPostEvent {
  type: 'post';
  seq?: number;
  at?: number;
  threadId: string;
  post: Record<string, unknown>;
  raw: Record<string, unknown>;
}

export interface BoardDoneEvent {
  type: 'done';
  seq?: number;
  at?: number;
  status: string;
  proposal?: Record<string, unknown> | null;
  raw: Record<string, unknown>;
}

export interface BoardGenericEvent {
  type: 'hello' | 'plan' | 'task' | 'raw';
  eventType: string;
  seq?: number;
  at?: number;
  payload: Record<string, unknown>;
  raw: Record<string, unknown>;
}

export type BoardEvent = BoardAskEvent | BoardPostEvent | BoardDoneEvent | BoardGenericEvent;

/** Normalize a raw gateway SSE run-event frame into an ergonomic high-level BoardEvent. */
export function normalizeBoardEvent(frame: SseFrame<unknown>): BoardEvent | null {
  const data = frame.data as Record<string, unknown> | null;
  if (!data || typeof data !== 'object') return null;
  const eventType = String(data.type || frame.event || 'raw');
  const payload = (data.payload && typeof data.payload === 'object' ? data.payload : data) as Record<string, unknown>;
  const seq = typeof data.seq === 'number' ? data.seq : undefined;
  const at = typeof data.at === 'number' ? data.at : undefined;

  if (eventType === 'hello') {
    return { type: 'hello', eventType, seq, at, payload, raw: data };
  }
  if (eventType === 'plan.ready') {
    return { type: 'plan', eventType, seq, at, payload, raw: data };
  }
  if (eventType.startsWith('task.')) {
    return { type: 'task', eventType, seq, at, payload, raw: data };
  }
  if (eventType === 'board.post') {
    const post = (payload.post && typeof payload.post === 'object' ? payload.post : {}) as Record<string, unknown>;
    if (post.kind === 'question') {
      const askObj = (post.ask && typeof post.ask === 'object' ? post.ask : {}) as Record<string, unknown>;
      return {
        type: 'ask',
        seq,
        at,
        threadId: String(post.threadId || ''),
        postId: post.id ? String(post.id) : undefined,
        by: String(post.by || 'agent'),
        question: String(post.text || ''),
        options: Array.isArray(askObj.options) ? askObj.options.map(String) : [],
        raw: data,
      };
    }
    return { type: 'post', seq, at, threadId: String(post.threadId || ''), post, raw: data };
  }
  if (eventType === 'run.done') {
    return {
      type: 'done',
      seq,
      at,
      status: String(payload.status || 'completed'),
      proposal: (payload.proposal && typeof payload.proposal === 'object' ? payload.proposal as Record<string, unknown> : null),
      raw: data,
    };
  }
  return { type: 'raw', eventType, seq, at, payload, raw: data };
}

export interface WaitOptions {
  /** Called when an agent pauses to ask the user; return the answer string to respond automatically. */
  onAsk?: (ask: BoardAskEvent) => string | void | Promise<string | void>;
  /** Called for every normalized event as it streams in. */
  onEvent?: (ev: BoardEvent) => void | Promise<void>;
  after?: number;
  signal?: AbortSignal;
}

/**
 * A live handle to a multi-agent Message Board run on the ChatPanel gateway.
 */
export class BoardRun {
  readonly id: string;
  readonly teams: TeamsApi;

  constructor(teams: TeamsApi, runId: string) {
    this.teams = teams;
    this.id = String(runId);
  }

  /** Fetch the raw run record (optional `events: true` includes the event log). */
  get(query?: { events?: boolean }, opts?: RequestOptions) {
    return this.teams.getRun(this.id, query, opts);
  }

  /** Fetch the pre-folded UI view model (plan, cited Final Answer, waiting asks, conversation feed). */
  async view(opts?: RequestOptions) {
    const res = await this.teams.view(this.id, opts);
    return res.view;
  }

  /** Build a structured markdown context document of this Board (or a single thread) ready to attach to chat. */
  async context(query?: { scope?: 'board' | 'thread'; threadId?: string; max?: number }, opts?: RequestOptions) {
    const res = await this.teams.context(this.id, query, opts);
    return res.context;
  }

  /** Open a new discussion thread on this Board. */
  openThread(body: { title?: string; kind?: string; text?: string; by?: string; refs?: string[] }, opts?: RequestOptions) {
    return this.teams.openThread(this.id, body, opts);
  }

  /** Post a note or decision into a thread. */
  post(threadId: string, text: string, extra?: { kind?: string; replyTo?: string; by?: string }, opts?: RequestOptions) {
    return this.teams.post(this.id, { threadId, text, ...extra }, opts);
  }

  /** Post a follow-up in a thread and wake an agent server-side to research and answer in-thread. */
  reply(threadId: string, text: string, extra?: { replyTo?: string; by?: string; postUserMessage?: boolean }, opts?: RequestOptions) {
    return this.teams.reply(this.id, threadId, { text, ...extra }, opts);
  }

  /** Answer an agent's waiting ask on a thread so it resumes immediately. */
  answer(threadId: string, text: string, extra?: { by?: string }, opts?: RequestOptions) {
    return this.teams.answer(this.id, { threadId, text, ...extra }, opts);
  }

  /** Approve or reject a finding or draft post. */
  decide(postId: string, status: 'approved' | 'rejected', extra?: { by?: string }, opts?: RequestOptions) {
    return this.teams.decide(this.id, { postId, status, ...extra }, opts);
  }

  /** Hand a running or waiting task to another model/agent mid-run. */
  handoff(taskId: string, model: string, extra?: { reason?: string; by?: string }, opts?: RequestOptions) {
    return this.teams.handoff(this.id, { taskId, model, ...extra }, opts);
  }

  /** Resume a stalled, waiting, or checkpointed run server-side on the gateway. */
  resume(body: { client?: string } = {}, opts?: RequestOptions) {
    return this.teams.resume(this.id, body, opts);
  }

  /** Fork this Board with a refined direction (carrying approved findings & Final Answer forward). */
  async fork(body: { request?: string; goal?: string; teamName?: string; budget?: Record<string, unknown>; carryFindings?: boolean; client?: string }, opts?: RequestOptions) {
    const res = await this.teams.fork(this.id, body, opts);
    return new BoardRun(this.teams, res.runId);
  }

  /** Export this Board as a standalone Markdown report (with numbered sources) or JSON bundle. */
  export(query?: { format?: 'markdown' | 'json' }, opts?: RequestOptions) {
    return this.teams.export(this.id, query, opts);
  }

  /** Request that a live run stop cleanly. */
  stop(opts?: RequestOptions) {
    return this.teams.stopRun(this.id, opts);
  }

  /** Stop (if live) and permanently delete this Board and all its threads. */
  delete(opts?: RequestOptions) {
    return this.teams.deleteRun(this.id, opts);
  }

  /** Stream normalized high-level BoardEvents over SSE. */
  async *watch(opts: { after?: number; signal?: AbortSignal } = {}): AsyncGenerator<BoardEvent> {
    const query = opts.after !== undefined ? { after: opts.after } : undefined;
    for await (const frame of this.teams.runEvents(this.id, query, { signal: opts.signal })) {
      const ev = normalizeBoardEvent(frame);
      if (ev) yield ev;
    }
  }

  /**
   * Watch the run until `run.done`, automatically answering any agent asks via `onAsk`,
   * then return the final pre-folded UI view model.
   */
  async waitUntilDone(opts: WaitOptions = {}) {
    for await (const ev of this.watch({ after: opts.after, signal: opts.signal })) {
      if (opts.onEvent) await opts.onEvent(ev);
      if (ev.type === 'hello') {
        const run = ev.payload?.run as Record<string, unknown> | undefined;
        const st = String(run?.status || '');
        if (st === 'completed' || st === 'failed' || st === 'stopped' || st === 'over-budget' || st === 'partial') {
          break;
        }
      }
      if (ev.type === 'ask' && opts.onAsk && ev.threadId) {
        const ans = await opts.onAsk(ev);
        if (typeof ans === 'string' && ans.trim()) {
          await this.answer(ev.threadId, ans.trim());
        }
      }
      if (ev.type === 'done') break;
    }
    return this.view({ signal: opts.signal });
  }
}
