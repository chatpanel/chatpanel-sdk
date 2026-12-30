import { describe, it } from 'node:test';
import assert from 'node:assert/strict';
import { ChatPanel } from '../dist/index.js';
import { scripted, json, sse } from './scripted-gateway.mjs';

describe('teams.launch & BoardRun orchestration helper', () => {
  it('launches a board run, watches events, answers asks, fetches view + context, and replies in-thread', async () => {
    const gw = await scripted({
      'POST /v1/teams/compose': json(200, { ok: true, team: { name: 'goal-research' }, domain: 'research', reasons: [], dryRun: { ok: true } }),
      'POST /v1/teams/runs/start': json(200, { ok: true, runId: 'run_sdk1', run: { id: 'run_sdk1', status: 'planning' } }),
      'GET /v1/teams/runs/run_sdk1/events': sse([
        'data: {"seq":-1,"type":"hello","payload":{"run":{"id":"run_sdk1","status":"running"}}}\n\n',
        'data: {"seq":1,"type":"board.post","payload":{"post":{"id":"q1","threadId":"th_ask1","by":"researcher","kind":"question","text":"Budget cap?","ask":{"options":["Under $50","Any"]}}}}\n\n',
        'data: {"seq":2,"type":"run.done","payload":{"status":"completed","proposal":{"text":"Done"}}}\n\n',
      ]),
      'POST /v1/teams/runs/run_sdk1/answer': json(200, { ok: true, run: { id: 'run_sdk1', status: 'running' } }),
      'GET /v1/teams/runs/run_sdk1/view': json(200, {
        ok: true,
        view: {
          id: 'run_sdk1',
          title: 'Compare cooling pads',
          status: 'completed',
          finalAnswer: { threadId: 'th_ans', markdown: 'Pick PCM Pad', citations: [{ n: 1, url: 'https://example.com/pcm' }] },
          plan: [{ id: 't1', status: 'ok' }],
        },
      }),
      'GET /v1/teams/runs/run_sdk1/context': json(200, {
        ok: true,
        context: { title: 'Board: Compare cooling pads', text: '# Agent Team Board', chars: 18, scope: 'board' },
      }),
      'POST /v1/teams/runs/run_sdk1/threads/th_ans/reply': json(200, {
        ok: true,
        run: { id: 'run_sdk1' },
        reply: 'Use a 24C bio-based PCM pad.',
        by: 'researcher',
      }),
      'POST /v1/teams/runs/run_sdk1/resume': json(200, { ok: true, runId: 'run_sdk1', run: { id: 'run_sdk1', status: 'running' } }),
      'POST /v1/teams/runs/run_sdk1/fork': json(200, { ok: true, runId: 'run_sdk2', parentRunId: 'run_sdk1' }),
      'GET /v1/teams/runs/run_sdk1/export': json(200, { ok: true, format: 'markdown', filename: 'run_sdk1.md', markdown: '# Compare cooling pads\n' }),
    }, { version: '0.277.0' });

    try {
      const cp = new ChatPanel({ baseUrl: gw.url, token: 'tok_test' });
      const composed = await cp.teams.compose({ goal: 'Compare cooling pads' });
      assert.equal(composed.domain, 'research');

      const run = await cp.teams.launch({ goal: 'Compare cooling pads' });
      assert.equal(run.id, 'run_sdk1');

      const seen = [];
      const view = await run.waitUntilDone({
        onEvent: (ev) => seen.push(ev.type),
        onAsk: (ask) => {
          assert.equal(ask.question, 'Budget cap?');
          return 'Under $50';
        },
      });
      assert.deepEqual(seen, ['hello', 'ask', 'done']);
      assert.equal(view.finalAnswer.citations[0].url, 'https://example.com/pcm');

      const ansCall = gw.calls.find((c) => c.path === '/v1/teams/runs/run_sdk1/answer');
      assert.deepEqual(ansCall.body, { threadId: 'th_ask1', text: 'Under $50' });

      const ctx = await run.context({ scope: 'board' });
      assert.equal(ctx.scope, 'board');
      assert.match(ctx.title, /Compare cooling pads/);

      const rep = await run.reply('th_ans', 'Passive conduction only?');
      assert.equal(rep.by, 'researcher');
      assert.match(rep.reply, /PCM pad/);

      const resumed = await cp.teams.attach('run_sdk1').resume();
      assert.equal(resumed.ok, true);

      const forked = await run.fork({ request: 'Compare travel weight' });
      assert.equal(forked.id, 'run_sdk2');

      const exported = await run.export({ format: 'markdown' });
      assert.equal(exported.filename, 'run_sdk1.md');
      assert.match(exported.markdown, /Compare cooling pads/);
    } finally {
      await gw.close();
    }
  });
});
