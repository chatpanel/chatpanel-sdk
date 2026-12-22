# ChatApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**chatCompletions**](ChatApi.md#chatCompletions) | **POST** /v1/chat/completions | One chat turn through the gateway (OpenAI-compatible). |
| [**chatCompletionsWithHttpInfo**](ChatApi.md#chatCompletionsWithHttpInfo) | **POST** /v1/chat/completions | One chat turn through the gateway (OpenAI-compatible). |



## chatCompletions

> ChatCompletion chatCompletions(chatCompletionRequest, xChatPanelRedaction, xChatPanelNames, xChatPanelRun)

One chat turn through the gateway (OpenAI-compatible).

Redacted on the way out, restored on the way back, routed by &#x60;model&#x60;. With &#x60;stream: true&#x60; the response is &#x60;text/event-stream&#x60; of OpenAI chunk objects ending in &#x60;data: [DONE]&#x60;. Send &#x60;tools&#x60; so a redacted turn can still act: the gateway relays a tool call back with real arguments and redacts the result. &#x60;X-ChatPanel-Redaction: off&#x60; is honoured only from a token-bearing caller (0.6.69+) and is recorded in the trace.  **Held when names could not be checked (gateway 0.239.0+).** With the person&#39;s setting \&quot;Hold the message if name detection fails\&quot; on (off by default), or &#x60;X-ChatPanel-Names: required&#x60; on the request, a turn bound for a model that is not on this computer is not sent when the name detector failed, timed out or is not running. The answer is **424** &#x60;{ error: { type: &#39;name_detection_failed&#39;, code: &#39;name_detection_failed&#39;, reason, message } }&#x60;, JSON also for a streaming request, and nothing went upstream. &#x60;reason&#x60; is &#x60;error&#x60;, &#x60;timeout&#x60;, &#x60;starting&#x60; or &#x60;not-running&#x60;. Try again, or have the person say to send it: &#x60;X-ChatPanel-Names: send-anyway&#x60;, honoured from the owner&#39;s own client, for that request.  **Permission prompts (gateway 0.25.0+).** List a function tool named &#x60;permission_prompt&#x60; to say your client can answer an agent&#39;s \&quot;may I run this?\&quot; — the gateway strips it from what the agent sees and lets the agent ask instead of denying headlessly. The question arrives as a &#x60;tool_calls&#x60; stop on that tool, its arguments &#x60;{ tool, input, description, path, rules }&#x60;; answer with a &#x60;tool&#x60; message whose content is the JSON &#x60;{ \&quot;behavior\&quot;: \&quot;allow\&quot; | \&quot;deny\&quot;, \&quot;scope\&quot;: \&quot;once\&quot; | \&quot;chat\&quot;, \&quot;message\&quot;?: string }&#x60;. Anything else is a deny.  **Two lanes.** An API destination (a cloud or local model endpoint) is a proxy hop and is open to any local caller. An AGENT destination (&#x60;codex&#x60;, &#x60;claude&#x60;, &#x60;opencode&#x60;, … — &#x60;provider_type: agent&#x60; in &#x60;GET /v1/models&#x60;) spawns a process on this machine, so the caller must hold the gateway token (0.9.0+): without it the gateway answers **401** &#x60;{ type: &#39;auth&#39;, code: &#39;agent_lane_token_required&#39; }&#x60;. The SDKs surface that as &#x60;ForbiddenError&#x60; with &#x60;status&#x60; 401. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ChatApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        ChatApi apiInstance = new ChatApi(defaultClient);
        ChatCompletionRequest chatCompletionRequest = new ChatCompletionRequest(); // ChatCompletionRequest | 
        String xChatPanelRedaction = "false"; // String | Turn redaction off for this turn — honoured only from a token-bearing caller (0.6.69+), recorded in the trace.
        String xChatPanelNames = "required"; // String | What this turn needs of the gateway's name detection (0.239.0+). `required`: answer 424 rather than send it with names unchecked. `send-anyway`: send this one all the same — honoured only from a token-bearing caller.
        String xChatPanelRun = "xChatPanelRun_example"; // String | A team role's run context (URL-encoded JSON) for the bridge (0.6.89+). Never a token.
        try {
            ChatCompletion result = apiInstance.chatCompletions(chatCompletionRequest, xChatPanelRedaction, xChatPanelNames, xChatPanelRun);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ChatApi#chatCompletions");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **chatCompletionRequest** | [**ChatCompletionRequest**](ChatCompletionRequest.md)|  | |
| **xChatPanelRedaction** | **String**| Turn redaction off for this turn — honoured only from a token-bearing caller (0.6.69+), recorded in the trace. | [optional] [enum: false] |
| **xChatPanelNames** | **String**| What this turn needs of the gateway&#39;s name detection (0.239.0+). &#x60;required&#x60;: answer 424 rather than send it with names unchecked. &#x60;send-anyway&#x60;: send this one all the same — honoured only from a token-bearing caller. | [optional] [enum: required, send-anyway] |
| **xChatPanelRun** | **String**| A team role&#39;s run context (URL-encoded JSON) for the bridge (0.6.89+). Never a token. | [optional] |

### Return type

[**ChatCompletion**](ChatCompletion.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, text/event-stream

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The completion, or a stream of chunks. |  -  |
| **401** | An agent destination was asked for by a caller without the gateway token. |  -  |
| **4XX** | An error, in the gateway&#39;s words. |  -  |
| **5XX** | An error, in the gateway&#39;s words. |  -  |

## chatCompletionsWithHttpInfo

> ApiResponse<ChatCompletion> chatCompletionsWithHttpInfo(chatCompletionRequest, xChatPanelRedaction, xChatPanelNames, xChatPanelRun)

One chat turn through the gateway (OpenAI-compatible).

Redacted on the way out, restored on the way back, routed by &#x60;model&#x60;. With &#x60;stream: true&#x60; the response is &#x60;text/event-stream&#x60; of OpenAI chunk objects ending in &#x60;data: [DONE]&#x60;. Send &#x60;tools&#x60; so a redacted turn can still act: the gateway relays a tool call back with real arguments and redacts the result. &#x60;X-ChatPanel-Redaction: off&#x60; is honoured only from a token-bearing caller (0.6.69+) and is recorded in the trace.  **Held when names could not be checked (gateway 0.239.0+).** With the person&#39;s setting \&quot;Hold the message if name detection fails\&quot; on (off by default), or &#x60;X-ChatPanel-Names: required&#x60; on the request, a turn bound for a model that is not on this computer is not sent when the name detector failed, timed out or is not running. The answer is **424** &#x60;{ error: { type: &#39;name_detection_failed&#39;, code: &#39;name_detection_failed&#39;, reason, message } }&#x60;, JSON also for a streaming request, and nothing went upstream. &#x60;reason&#x60; is &#x60;error&#x60;, &#x60;timeout&#x60;, &#x60;starting&#x60; or &#x60;not-running&#x60;. Try again, or have the person say to send it: &#x60;X-ChatPanel-Names: send-anyway&#x60;, honoured from the owner&#39;s own client, for that request.  **Permission prompts (gateway 0.25.0+).** List a function tool named &#x60;permission_prompt&#x60; to say your client can answer an agent&#39;s \&quot;may I run this?\&quot; — the gateway strips it from what the agent sees and lets the agent ask instead of denying headlessly. The question arrives as a &#x60;tool_calls&#x60; stop on that tool, its arguments &#x60;{ tool, input, description, path, rules }&#x60;; answer with a &#x60;tool&#x60; message whose content is the JSON &#x60;{ \&quot;behavior\&quot;: \&quot;allow\&quot; | \&quot;deny\&quot;, \&quot;scope\&quot;: \&quot;once\&quot; | \&quot;chat\&quot;, \&quot;message\&quot;?: string }&#x60;. Anything else is a deny.  **Two lanes.** An API destination (a cloud or local model endpoint) is a proxy hop and is open to any local caller. An AGENT destination (&#x60;codex&#x60;, &#x60;claude&#x60;, &#x60;opencode&#x60;, … — &#x60;provider_type: agent&#x60; in &#x60;GET /v1/models&#x60;) spawns a process on this machine, so the caller must hold the gateway token (0.9.0+): without it the gateway answers **401** &#x60;{ type: &#39;auth&#39;, code: &#39;agent_lane_token_required&#39; }&#x60;. The SDKs surface that as &#x60;ForbiddenError&#x60; with &#x60;status&#x60; 401. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ChatApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        ChatApi apiInstance = new ChatApi(defaultClient);
        ChatCompletionRequest chatCompletionRequest = new ChatCompletionRequest(); // ChatCompletionRequest | 
        String xChatPanelRedaction = "false"; // String | Turn redaction off for this turn — honoured only from a token-bearing caller (0.6.69+), recorded in the trace.
        String xChatPanelNames = "required"; // String | What this turn needs of the gateway's name detection (0.239.0+). `required`: answer 424 rather than send it with names unchecked. `send-anyway`: send this one all the same — honoured only from a token-bearing caller.
        String xChatPanelRun = "xChatPanelRun_example"; // String | A team role's run context (URL-encoded JSON) for the bridge (0.6.89+). Never a token.
        try {
            ApiResponse<ChatCompletion> response = apiInstance.chatCompletionsWithHttpInfo(chatCompletionRequest, xChatPanelRedaction, xChatPanelNames, xChatPanelRun);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ChatApi#chatCompletions");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **chatCompletionRequest** | [**ChatCompletionRequest**](ChatCompletionRequest.md)|  | |
| **xChatPanelRedaction** | **String**| Turn redaction off for this turn — honoured only from a token-bearing caller (0.6.69+), recorded in the trace. | [optional] [enum: false] |
| **xChatPanelNames** | **String**| What this turn needs of the gateway&#39;s name detection (0.239.0+). &#x60;required&#x60;: answer 424 rather than send it with names unchecked. &#x60;send-anyway&#x60;: send this one all the same — honoured only from a token-bearing caller. | [optional] [enum: required, send-anyway] |
| **xChatPanelRun** | **String**| A team role&#39;s run context (URL-encoded JSON) for the bridge (0.6.89+). Never a token. | [optional] |

### Return type

ApiResponse<[**ChatCompletion**](ChatCompletion.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, text/event-stream

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The completion, or a stream of chunks. |  -  |
| **401** | An agent destination was asked for by a caller without the gateway token. |  -  |
| **4XX** | An error, in the gateway&#39;s words. |  -  |
| **5XX** | An error, in the gateway&#39;s words. |  -  |

