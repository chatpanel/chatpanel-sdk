# \ChatApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**chat_completions**](ChatApi.md#chat_completions) | **POST** /v1/chat/completions | One chat turn through the gateway (OpenAI-compatible).



## chat_completions

> models::ChatCompletion chat_completions(chat_completion_request, x_chat_panel_redaction, x_chat_panel_names, x_chat_panel_run)
One chat turn through the gateway (OpenAI-compatible).

Redacted on the way out, restored on the way back, routed by `model`. With `stream: true` the response is `text/event-stream` of OpenAI chunk objects ending in `data: [DONE]`. Send `tools` so a redacted turn can still act: the gateway relays a tool call back with real arguments and redacts the result. `X-ChatPanel-Redaction: off` is honoured only from a token-bearing caller (0.6.69+) and is recorded in the trace.  **Held when names could not be checked (gateway 0.239.0+).** With the person's setting \"Hold the message if name detection fails\" on (off by default), or `X-ChatPanel-Names: required` on the request, a turn bound for a model that is not on this computer is not sent when the name detector failed, timed out or is not running. The answer is **424** `{ error: { type: 'name_detection_failed', code: 'name_detection_failed', reason, message } }`, JSON also for a streaming request, and nothing went upstream. `reason` is `error`, `timeout`, `starting` or `not-running`. Try again, or have the person say to send it: `X-ChatPanel-Names: send-anyway`, honoured from the owner's own client, for that request.  **Permission prompts (gateway 0.25.0+).** List a function tool named `permission_prompt` to say your client can answer an agent's \"may I run this?\" — the gateway strips it from what the agent sees and lets the agent ask instead of denying headlessly. The question arrives as a `tool_calls` stop on that tool, its arguments `{ tool, input, description, path, rules }`; answer with a `tool` message whose content is the JSON `{ \"behavior\": \"allow\" | \"deny\", \"scope\": \"once\" | \"chat\", \"message\"?: string }`. Anything else is a deny.  **Two lanes.** An API destination (a cloud or local model endpoint) is a proxy hop and is open to any local caller. An AGENT destination (`codex`, `claude`, `opencode`, … — `provider_type: agent` in `GET /v1/models`) spawns a process on this machine, so the caller must hold the gateway token (0.9.0+): without it the gateway answers **401** `{ type: 'auth', code: 'agent_lane_token_required' }`. The SDKs surface that as `ForbiddenError` with `status` 401. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**chat_completion_request** | [**ChatCompletionRequest**](ChatCompletionRequest.md) |  | [required] |
**x_chat_panel_redaction** | Option<**String**> | Turn redaction off for this turn — honoured only from a token-bearing caller (0.6.69+), recorded in the trace. |  |
**x_chat_panel_names** | Option<**String**> | What this turn needs of the gateway's name detection (0.239.0+). `required`: answer 424 rather than send it with names unchecked. `send-anyway`: send this one all the same — honoured only from a token-bearing caller. |  |
**x_chat_panel_run** | Option<**String**> | A team role's run context (URL-encoded JSON) for the bridge (0.6.89+). Never a token. |  |

### Return type

[**models::ChatCompletion**](ChatCompletion.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, text/event-stream

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

