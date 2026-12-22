# CapabilitiesApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**capabilitiesDecide**](CapabilitiesApi.md#capabilitiesDecide) | **POST** /v1/decide | Typed decisions over a text — a choice, a score or a yes/no, each with a probability. |
| [**capabilitiesDecideWithHttpInfo**](CapabilitiesApi.md#capabilitiesDecideWithHttpInfo) | **POST** /v1/decide | Typed decisions over a text — a choice, a score or a yes/no, each with a probability. |
| [**capabilitiesDeleteKeptAudio**](CapabilitiesApi.md#capabilitiesDeleteKeptAudio) | **DELETE** /v1/stt/kept | Delete all the kept audio. |
| [**capabilitiesDeleteKeptAudioWithHttpInfo**](CapabilitiesApi.md#capabilitiesDeleteKeptAudioWithHttpInfo) | **DELETE** /v1/stt/kept | Delete all the kept audio. |
| [**capabilitiesDetect**](CapabilitiesApi.md#capabilitiesDetect) | **POST** /v1/detect | Find entities in text — the model&#39;s own labels, with offsets and scores. |
| [**capabilitiesDetectWithHttpInfo**](CapabilitiesApi.md#capabilitiesDetectWithHttpInfo) | **POST** /v1/detect | Find entities in text — the model&#39;s own labels, with offsets and scores. |
| [**capabilitiesDictationEdit**](CapabilitiesApi.md#capabilitiesDictationEdit) | **POST** /v1/dictation/edit | What a finished dictation utterance does — words to write, or an edit — decided in milliseconds. |
| [**capabilitiesDictationEditWithHttpInfo**](CapabilitiesApi.md#capabilitiesDictationEditWithHttpInfo) | **POST** /v1/dictation/edit | What a finished dictation utterance does — words to write, or an edit — decided in milliseconds. |
| [**capabilitiesDictationEditStatus**](CapabilitiesApi.md#capabilitiesDictationEditStatus) | **GET** /v1/dictation/edit | Whether spoken edits work right now — for a settings page to say plainly. |
| [**capabilitiesDictationEditStatusWithHttpInfo**](CapabilitiesApi.md#capabilitiesDictationEditStatusWithHttpInfo) | **GET** /v1/dictation/edit | Whether spoken edits work right now — for a settings page to say plainly. |
| [**capabilitiesEmbed**](CapabilitiesApi.md#capabilitiesEmbed) | **POST** /v1/embeddings | One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default. |
| [**capabilitiesEmbedWithHttpInfo**](CapabilitiesApi.md#capabilitiesEmbedWithHttpInfo) | **POST** /v1/embeddings | One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default. |
| [**capabilitiesForgetKeptAudio**](CapabilitiesApi.md#capabilitiesForgetKeptAudio) | **POST** /v1/stt/kept/forget | Delete the audio kept of these meetings. |
| [**capabilitiesForgetKeptAudioWithHttpInfo**](CapabilitiesApi.md#capabilitiesForgetKeptAudioWithHttpInfo) | **POST** /v1/stt/kept/forget | Delete the audio kept of these meetings. |
| [**capabilitiesKeptAudio**](CapabilitiesApi.md#capabilitiesKeptAudio) | **GET** /v1/stt/kept | The audio the person chose to keep — how much, and where. |
| [**capabilitiesKeptAudioWithHttpInfo**](CapabilitiesApi.md#capabilitiesKeptAudioWithHttpInfo) | **GET** /v1/stt/kept | The audio the person chose to keep — how much, and where. |
| [**capabilitiesList**](CapabilitiesApi.md#capabilitiesList) | **GET** /v1/capabilities | What this provider can do — which capabilities, models, measured cost and runtime state. |
| [**capabilitiesListWithHttpInfo**](CapabilitiesApi.md#capabilitiesListWithHttpInfo) | **GET** /v1/capabilities | What this provider can do — which capabilities, models, measured cost and runtime state. |
| [**capabilitiesRerank**](CapabilitiesApi.md#capabilitiesRerank) | **POST** /v1/rerank | Order documents by relevance to a query — a cross-encoder, no language model. |
| [**capabilitiesRerankWithHttpInfo**](CapabilitiesApi.md#capabilitiesRerankWithHttpInfo) | **POST** /v1/rerank | Order documents by relevance to a query — a cross-encoder, no language model. |



## capabilitiesDecide

> DecideResponse capabilitiesDecide(decideRequest)

Typed decisions over a text — a choice, a score or a yes/no, each with a probability.

ChatPanel&#39;s &#x60;decide&#x60; signature (docs/capability-endpoints.md §4.2): &#x60;state&#x60; is the text judged, &#x60;questions&#x60; are keyed by identifier — a &#x60;choice&#x60; picks one of its &#x60;options&#x60;, a &#x60;score&#x60; places the state on &#x60;options&#x60; read as an ordered rubric, a &#x60;noul&#x60; is yes/no. Served BY PROXY through the adapter the config names: the &#x60;opendecision&#x60; container started under Settings › Runtime (TypeSafe&#39;s &#x60;/v1/systemone&#x60; shape, loopback-only), or a server &#x60;capabilities.decide&#x60; names (a Jev endpoint with a token, another gateway). &#x60;calibrated&#x60; in the response says whether &#x60;p&#x60; may be read as a probability — an NLI concentration (OpenDecision) is not one. Errors as &#x60;/v1/rerank&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        DecideRequest decideRequest = new DecideRequest(); // DecideRequest | 
        try {
            DecideResponse result = apiInstance.capabilitiesDecide(decideRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDecide");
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
| **decideRequest** | [**DecideRequest**](DecideRequest.md)|  | |

### Return type

[**DecideResponse**](DecideResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | An answer per question. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | No decision model is configured (&#x60;no_provider&#x60;), or the model asked for is not the one served (&#x60;model_not_found&#x60;). |  -  |
| **502** | The provider answered but not in the contract&#39;s shape (&#x60;bad_shape&#x60;) or with an error (&#x60;provider_error&#x60;). |  -  |
| **503** | The provider did not answer (&#x60;provider_unavailable&#x60;) or the budget cannot be met (&#x60;over_budget&#x60;). |  -  |

## capabilitiesDecideWithHttpInfo

> ApiResponse<DecideResponse> capabilitiesDecideWithHttpInfo(decideRequest)

Typed decisions over a text — a choice, a score or a yes/no, each with a probability.

ChatPanel&#39;s &#x60;decide&#x60; signature (docs/capability-endpoints.md §4.2): &#x60;state&#x60; is the text judged, &#x60;questions&#x60; are keyed by identifier — a &#x60;choice&#x60; picks one of its &#x60;options&#x60;, a &#x60;score&#x60; places the state on &#x60;options&#x60; read as an ordered rubric, a &#x60;noul&#x60; is yes/no. Served BY PROXY through the adapter the config names: the &#x60;opendecision&#x60; container started under Settings › Runtime (TypeSafe&#39;s &#x60;/v1/systemone&#x60; shape, loopback-only), or a server &#x60;capabilities.decide&#x60; names (a Jev endpoint with a token, another gateway). &#x60;calibrated&#x60; in the response says whether &#x60;p&#x60; may be read as a probability — an NLI concentration (OpenDecision) is not one. Errors as &#x60;/v1/rerank&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        DecideRequest decideRequest = new DecideRequest(); // DecideRequest | 
        try {
            ApiResponse<DecideResponse> response = apiInstance.capabilitiesDecideWithHttpInfo(decideRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDecide");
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
| **decideRequest** | [**DecideRequest**](DecideRequest.md)|  | |

### Return type

ApiResponse<[**DecideResponse**](DecideResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | An answer per question. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | No decision model is configured (&#x60;no_provider&#x60;), or the model asked for is not the one served (&#x60;model_not_found&#x60;). |  -  |
| **502** | The provider answered but not in the contract&#39;s shape (&#x60;bad_shape&#x60;) or with an error (&#x60;provider_error&#x60;). |  -  |
| **503** | The provider did not answer (&#x60;provider_unavailable&#x60;) or the budget cannot be met (&#x60;over_budget&#x60;). |  -  |


## capabilitiesDeleteKeptAudio

> CapabilitiesDeleteKeptAudio200Response capabilitiesDeleteKeptAudio()

Delete all the kept audio.

Removes every kept session&#39;s folder. A session still being recorded is not cut: it is counted in &#x60;skipped&#x60; and kept until it ends. Local only. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        try {
            CapabilitiesDeleteKeptAudio200Response result = apiInstance.capabilitiesDeleteKeptAudio();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDeleteKeptAudio");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**CapabilitiesDeleteKeptAudio200Response**](CapabilitiesDeleteKeptAudio200Response.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | How many were deleted, and how many were still recording. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |

## capabilitiesDeleteKeptAudioWithHttpInfo

> ApiResponse<CapabilitiesDeleteKeptAudio200Response> capabilitiesDeleteKeptAudioWithHttpInfo()

Delete all the kept audio.

Removes every kept session&#39;s folder. A session still being recorded is not cut: it is counted in &#x60;skipped&#x60; and kept until it ends. Local only. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        try {
            ApiResponse<CapabilitiesDeleteKeptAudio200Response> response = apiInstance.capabilitiesDeleteKeptAudioWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDeleteKeptAudio");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

ApiResponse<[**CapabilitiesDeleteKeptAudio200Response**](CapabilitiesDeleteKeptAudio200Response.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | How many were deleted, and how many were still recording. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |


## capabilitiesDetect

> DetectResponse capabilitiesDetect(detectRequest)

Find entities in text — the model&#39;s own labels, with offsets and scores.

The standard &#x60;detect&#x60; signature over the in-process entity detector. Labels are the model&#39;s own (&#x60;private_person&#x60;, &#x60;PER&#x60;, &#x60;GIVENNAME&#x60;…) — the client maps them; the vocabulary is listed by &#x60;GET /v1/capabilities&#x60;. &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the provider&#39;s own latency record before the model runs, never missed. An engine that is still loading answers 503 &#x60;detector_unready&#x60;; an empty &#x60;entities&#x60; on 200 means the model found nothing. Raw text reaches the model here and nowhere else — this route is loopback-only like the rest of the gateway. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        DetectRequest detectRequest = new DetectRequest(); // DetectRequest | 
        try {
            DetectResponse result = apiInstance.capabilitiesDetect(detectRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDetect");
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
| **detectRequest** | [**DetectRequest**](DetectRequest.md)|  | |

### Return type

[**DetectResponse**](DetectResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The spans found. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **503** | The detector is not ready (&#x60;detector_unready&#x60;, &#x60;detector_error&#x60;) or the budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60; and &#x60;budgetMs&#x60;). |  -  |

## capabilitiesDetectWithHttpInfo

> ApiResponse<DetectResponse> capabilitiesDetectWithHttpInfo(detectRequest)

Find entities in text — the model&#39;s own labels, with offsets and scores.

The standard &#x60;detect&#x60; signature over the in-process entity detector. Labels are the model&#39;s own (&#x60;private_person&#x60;, &#x60;PER&#x60;, &#x60;GIVENNAME&#x60;…) — the client maps them; the vocabulary is listed by &#x60;GET /v1/capabilities&#x60;. &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the provider&#39;s own latency record before the model runs, never missed. An engine that is still loading answers 503 &#x60;detector_unready&#x60;; an empty &#x60;entities&#x60; on 200 means the model found nothing. Raw text reaches the model here and nowhere else — this route is loopback-only like the rest of the gateway. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        DetectRequest detectRequest = new DetectRequest(); // DetectRequest | 
        try {
            ApiResponse<DetectResponse> response = apiInstance.capabilitiesDetectWithHttpInfo(detectRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDetect");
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
| **detectRequest** | [**DetectRequest**](DetectRequest.md)|  | |

### Return type

ApiResponse<[**DetectResponse**](DetectResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The spans found. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **503** | The detector is not ready (&#x60;detector_unready&#x60;, &#x60;detector_error&#x60;) or the budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60; and &#x60;budgetMs&#x60;). |  -  |


## capabilitiesDictationEdit

> DictationEditResponse capabilitiesDictationEdit(dictationEditRequest)

What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.

ChatPanel&#39;s narrow model (ChatPanel/dictation-edit-mmbert-small on Hugging Face, MIT) reads one finished utterance with the end of what was written and classifies it: &#x60;text&#x60; (the usual case), &#x60;scratch&#x60;, &#x60;replace&#x60;, &#x60;change&#x60;, &#x60;rename_speaker&#x60;, &#x60;language&#x60;, &#x60;transform&#x60; (a rewrite request) or &#x60;transform_stop&#x60;. It never generates text: the words of an edit are the utterance&#39;s own. The CLIENT applies the decision with &#x60;@chatpanel/events&#x60; &#x60;dictation-edit.js&#x60;, whose rules keep what was heard (nothing removed by voice in a room or a meeting, a large removal asks first, the original kept for Undo). The first request starts the engine (a one-time download); until it is ready, when &#x60;dictationEdit.enabled&#x60; is false, and on any failure the answer is &#x60;text&#x60; — the words written as heard. The npm gateway runs the model; the standalone binary answers &#x60;text&#x60; with &#x60;state: error&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        DictationEditRequest dictationEditRequest = new DictationEditRequest(); // DictationEditRequest | 
        try {
            DictationEditResponse result = apiInstance.capabilitiesDictationEdit(dictationEditRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDictationEdit");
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
| **dictationEditRequest** | [**DictationEditRequest**](DictationEditRequest.md)|  | |

### Return type

[**DictationEditResponse**](DictationEditResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The decision, how sure the model was, and the engine&#39;s state. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |

## capabilitiesDictationEditWithHttpInfo

> ApiResponse<DictationEditResponse> capabilitiesDictationEditWithHttpInfo(dictationEditRequest)

What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.

ChatPanel&#39;s narrow model (ChatPanel/dictation-edit-mmbert-small on Hugging Face, MIT) reads one finished utterance with the end of what was written and classifies it: &#x60;text&#x60; (the usual case), &#x60;scratch&#x60;, &#x60;replace&#x60;, &#x60;change&#x60;, &#x60;rename_speaker&#x60;, &#x60;language&#x60;, &#x60;transform&#x60; (a rewrite request) or &#x60;transform_stop&#x60;. It never generates text: the words of an edit are the utterance&#39;s own. The CLIENT applies the decision with &#x60;@chatpanel/events&#x60; &#x60;dictation-edit.js&#x60;, whose rules keep what was heard (nothing removed by voice in a room or a meeting, a large removal asks first, the original kept for Undo). The first request starts the engine (a one-time download); until it is ready, when &#x60;dictationEdit.enabled&#x60; is false, and on any failure the answer is &#x60;text&#x60; — the words written as heard. The npm gateway runs the model; the standalone binary answers &#x60;text&#x60; with &#x60;state: error&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        DictationEditRequest dictationEditRequest = new DictationEditRequest(); // DictationEditRequest | 
        try {
            ApiResponse<DictationEditResponse> response = apiInstance.capabilitiesDictationEditWithHttpInfo(dictationEditRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDictationEdit");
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
| **dictationEditRequest** | [**DictationEditRequest**](DictationEditRequest.md)|  | |

### Return type

ApiResponse<[**DictationEditResponse**](DictationEditResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The decision, how sure the model was, and the engine&#39;s state. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |


## capabilitiesDictationEditStatus

> DictationEditStatus capabilitiesDictationEditStatus()

Whether spoken edits work right now — for a settings page to say plainly.

The edit engine&#39;s state (&#x60;ready&#x60;, &#x60;loading&#x60;, &#x60;downloading&#x60;, &#x60;error&#x60; with its reason, &#x60;off&#x60; until first use), its model, whether the model is on disk, and whether the gateway has the feature enabled. Read-only: it never starts the engine or downloads anything. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        try {
            DictationEditStatus result = apiInstance.capabilitiesDictationEditStatus();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDictationEditStatus");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**DictationEditStatus**](DictationEditStatus.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The engine&#39;s state. |  -  |

## capabilitiesDictationEditStatusWithHttpInfo

> ApiResponse<DictationEditStatus> capabilitiesDictationEditStatusWithHttpInfo()

Whether spoken edits work right now — for a settings page to say plainly.

The edit engine&#39;s state (&#x60;ready&#x60;, &#x60;loading&#x60;, &#x60;downloading&#x60;, &#x60;error&#x60; with its reason, &#x60;off&#x60; until first use), its model, whether the model is on disk, and whether the gateway has the feature enabled. Read-only: it never starts the engine or downloads anything. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        try {
            ApiResponse<DictationEditStatus> response = apiInstance.capabilitiesDictationEditStatusWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesDictationEditStatus");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

ApiResponse<[**DictationEditStatus**](DictationEditStatus.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The engine&#39;s state. |  -  |


## capabilitiesEmbed

> EmbedResponse capabilitiesEmbed(embedRequest)

One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default.

The &#x60;embed&#x60; capability (docs/capability-endpoints.md C4), served since 0.101.0 by the in-process embedder (&#x60;Xenova/multilingual-e5-small&#x60; by default, 384 dimensions, q8 on the ONNX runtime; &#x60;Xenova/all-MiniLM-L6-v2&#x60; as the lighter English-only pick) — or by the server &#x60;capabilities.embed&#x60; names, through its adapter. &#x60;input&#x60; is a string or up to 256 strings; &#x60;kind&#x60; says whether they are queries or passages (E5 prefixes each). The vectors are unit length, so cosine is a dot product. 503 &#x60;provider_warming&#x60; while the model downloads (the first call starts it; a caller is never held), 404 &#x60;no_provider&#x60; when it is turned off (&#x60;capabilities.embed.provider &#x3D; none&#x60;), &#x60;budgetMs&#x60; refused from the record like every capability. The knowledge base (&#x60;/v1/kb&#x60;) uses this for its vector lane; it works on words and the graph until the model is on disk. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        EmbedRequest embedRequest = new EmbedRequest(); // EmbedRequest | 
        try {
            EmbedResponse result = apiInstance.capabilitiesEmbed(embedRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesEmbed");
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
| **embedRequest** | [**EmbedRequest**](EmbedRequest.md)|  | |

### Return type

[**EmbedResponse**](EmbedResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One embedding per input, in order. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | Turned off (&#x60;no_provider&#x60;), or a &#x60;model&#x60; this gateway does not serve (&#x60;model_not_found&#x60;). |  -  |
| **503** | The model is downloading (&#x60;provider_warming&#x60;, with &#x60;progress&#x60;), the budget cannot be met (&#x60;over_budget&#x60;), or the provider did not answer (&#x60;provider_unavailable&#x60;). |  -  |

## capabilitiesEmbedWithHttpInfo

> ApiResponse<EmbedResponse> capabilitiesEmbedWithHttpInfo(embedRequest)

One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default.

The &#x60;embed&#x60; capability (docs/capability-endpoints.md C4), served since 0.101.0 by the in-process embedder (&#x60;Xenova/multilingual-e5-small&#x60; by default, 384 dimensions, q8 on the ONNX runtime; &#x60;Xenova/all-MiniLM-L6-v2&#x60; as the lighter English-only pick) — or by the server &#x60;capabilities.embed&#x60; names, through its adapter. &#x60;input&#x60; is a string or up to 256 strings; &#x60;kind&#x60; says whether they are queries or passages (E5 prefixes each). The vectors are unit length, so cosine is a dot product. 503 &#x60;provider_warming&#x60; while the model downloads (the first call starts it; a caller is never held), 404 &#x60;no_provider&#x60; when it is turned off (&#x60;capabilities.embed.provider &#x3D; none&#x60;), &#x60;budgetMs&#x60; refused from the record like every capability. The knowledge base (&#x60;/v1/kb&#x60;) uses this for its vector lane; it works on words and the graph until the model is on disk. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        EmbedRequest embedRequest = new EmbedRequest(); // EmbedRequest | 
        try {
            ApiResponse<EmbedResponse> response = apiInstance.capabilitiesEmbedWithHttpInfo(embedRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesEmbed");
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
| **embedRequest** | [**EmbedRequest**](EmbedRequest.md)|  | |

### Return type

ApiResponse<[**EmbedResponse**](EmbedResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One embedding per input, in order. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | Turned off (&#x60;no_provider&#x60;), or a &#x60;model&#x60; this gateway does not serve (&#x60;model_not_found&#x60;). |  -  |
| **503** | The model is downloading (&#x60;provider_warming&#x60;, with &#x60;progress&#x60;), the budget cannot be met (&#x60;over_budget&#x60;), or the provider did not answer (&#x60;provider_unavailable&#x60;). |  -  |


## capabilitiesForgetKeptAudio

> KeptAudioRemoved capabilitiesForgetKeptAudio(capabilitiesForgetKeptAudioRequest)

Delete the audio kept of these meetings.

Deleting a meeting deletes the audio kept of it: a tombstone sent to &#x60;PUT /v1/history/records&#x60; does it by itself. This is for a client whose records are not synced here. Only sessions kept for the meetings named go; one still recording goes when it ends (&#x60;recording&#x60;), and one that could not be removed is counted in &#x60;failed&#x60; and tried again at the next deletion or sweep. Ask only a gateway whose &#x60;GET /v1/stt/kept&#x60; says &#x60;forgets&#x60;. Local only. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        CapabilitiesForgetKeptAudioRequest capabilitiesForgetKeptAudioRequest = new CapabilitiesForgetKeptAudioRequest(); // CapabilitiesForgetKeptAudioRequest | 
        try {
            KeptAudioRemoved result = apiInstance.capabilitiesForgetKeptAudio(capabilitiesForgetKeptAudioRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesForgetKeptAudio");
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
| **capabilitiesForgetKeptAudioRequest** | [**CapabilitiesForgetKeptAudioRequest**](CapabilitiesForgetKeptAudioRequest.md)|  | |

### Return type

[**KeptAudioRemoved**](KeptAudioRemoved.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was removed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |

## capabilitiesForgetKeptAudioWithHttpInfo

> ApiResponse<KeptAudioRemoved> capabilitiesForgetKeptAudioWithHttpInfo(capabilitiesForgetKeptAudioRequest)

Delete the audio kept of these meetings.

Deleting a meeting deletes the audio kept of it: a tombstone sent to &#x60;PUT /v1/history/records&#x60; does it by itself. This is for a client whose records are not synced here. Only sessions kept for the meetings named go; one still recording goes when it ends (&#x60;recording&#x60;), and one that could not be removed is counted in &#x60;failed&#x60; and tried again at the next deletion or sweep. Ask only a gateway whose &#x60;GET /v1/stt/kept&#x60; says &#x60;forgets&#x60;. Local only. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        CapabilitiesForgetKeptAudioRequest capabilitiesForgetKeptAudioRequest = new CapabilitiesForgetKeptAudioRequest(); // CapabilitiesForgetKeptAudioRequest | 
        try {
            ApiResponse<KeptAudioRemoved> response = apiInstance.capabilitiesForgetKeptAudioWithHttpInfo(capabilitiesForgetKeptAudioRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesForgetKeptAudio");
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
| **capabilitiesForgetKeptAudioRequest** | [**CapabilitiesForgetKeptAudioRequest**](CapabilitiesForgetKeptAudioRequest.md)|  | |

### Return type

ApiResponse<[**KeptAudioRemoved**](KeptAudioRemoved.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was removed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |


## capabilitiesKeptAudio

> KeptAudio capabilitiesKeptAudio()

The audio the person chose to keep — how much, and where.

With Settings › Speech \&quot;Keep the audio of recordings and dictations\&quot; on (off unless turned on), a client opens each speech session with &#x60;keep: true&#x60; and the gateway keeps that session on this computer: &#x60;audio.wav&#x60; (16 kHz mono), &#x60;events.jsonl&#x60; (its lines and the voice edits decided on it) and &#x60;session.json&#x60;, one folder per session under &#x60;folder&#x60; (0700, files 0600; never in a backup or a sync, never sent anywhere). Counts, sizes and paths — never the audio or the words. Local only: it describes files on this computer. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        try {
            KeptAudio result = apiInstance.capabilitiesKeptAudio();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesKeptAudio");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**KeptAudio**](KeptAudio.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What is kept. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |

## capabilitiesKeptAudioWithHttpInfo

> ApiResponse<KeptAudio> capabilitiesKeptAudioWithHttpInfo()

The audio the person chose to keep — how much, and where.

With Settings › Speech \&quot;Keep the audio of recordings and dictations\&quot; on (off unless turned on), a client opens each speech session with &#x60;keep: true&#x60; and the gateway keeps that session on this computer: &#x60;audio.wav&#x60; (16 kHz mono), &#x60;events.jsonl&#x60; (its lines and the voice edits decided on it) and &#x60;session.json&#x60;, one folder per session under &#x60;folder&#x60; (0700, files 0600; never in a backup or a sync, never sent anywhere). Counts, sizes and paths — never the audio or the words. Local only: it describes files on this computer. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        try {
            ApiResponse<KeptAudio> response = apiInstance.capabilitiesKeptAudioWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesKeptAudio");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

ApiResponse<[**KeptAudio**](KeptAudio.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What is kept. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |


## capabilitiesList

> CapabilitiesDocument capabilitiesList()

What this provider can do — which capabilities, models, measured cost and runtime state.

The discovery document a client chooses a provider from: one entry per capability (&#x60;detect&#x60;, &#x60;stt&#x60;, &#x60;tts&#x60; today; &#x60;decide&#x60;, &#x60;rerank&#x60;, &#x60;embed&#x60; as they land), each at its standard route, with the models it can serve, the loaded model&#39;s own label vocabulary (&#x60;detect&#x60;), the measured latency record, and the runtime&#39;s state. Never loads a model. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        try {
            CapabilitiesDocument result = apiInstance.capabilitiesList();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesList");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**CapabilitiesDocument**](CapabilitiesDocument.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The provider&#39;s capabilities. |  -  |

## capabilitiesListWithHttpInfo

> ApiResponse<CapabilitiesDocument> capabilitiesListWithHttpInfo()

What this provider can do — which capabilities, models, measured cost and runtime state.

The discovery document a client chooses a provider from: one entry per capability (&#x60;detect&#x60;, &#x60;stt&#x60;, &#x60;tts&#x60; today; &#x60;decide&#x60;, &#x60;rerank&#x60;, &#x60;embed&#x60; as they land), each at its standard route, with the models it can serve, the loaded model&#39;s own label vocabulary (&#x60;detect&#x60;), the measured latency record, and the runtime&#39;s state. Never loads a model. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        try {
            ApiResponse<CapabilitiesDocument> response = apiInstance.capabilitiesListWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesList");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

ApiResponse<[**CapabilitiesDocument**](CapabilitiesDocument.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The provider&#39;s capabilities. |  -  |


## capabilitiesRerank

> RerankResponse capabilitiesRerank(rerankRequest)

Order documents by relevance to a query — a cross-encoder, no language model.

The Cohere / Jina rerank shape, served BY PROXY: the gateway forwards to the reranker it is pointed at — the &#x60;reranker&#x60; container started under Settings › Runtime (Text Embeddings Inference with &#x60;BAAI/bge-reranker-v2-m3&#x60;, loopback-only), or the server &#x60;capabilities.rerank&#x60; names — through the adapter that speaks its wire, and validates the answer against the contract before it leaves (a wrong shape is 502 &#x60;bad_shape&#x60;, never a bad order). &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the gateway&#39;s own latency record before dialling. 404 &#x60;no_provider&#x60; until a provider is configured; 503 &#x60;provider_unavailable&#x60; when it does not answer. &#x60;GET /v1/capabilities&#x60; lists it only while configured. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        RerankRequest rerankRequest = new RerankRequest(); // RerankRequest | 
        try {
            RerankResponse result = apiInstance.capabilitiesRerank(rerankRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesRerank");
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
| **rerankRequest** | [**RerankRequest**](RerankRequest.md)|  | |

### Return type

[**RerankResponse**](RerankResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The documents&#39; indexes, best first. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | No reranker is configured (&#x60;no_provider&#x60;), or the model asked for is not the one served (&#x60;model_not_found&#x60;). |  -  |
| **502** | The provider answered but not in the contract&#39;s shape (&#x60;bad_shape&#x60;) or with an error (&#x60;provider_error&#x60;). |  -  |
| **503** | The provider did not answer (&#x60;provider_unavailable&#x60;) or the budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60; and &#x60;budgetMs&#x60;). |  -  |

## capabilitiesRerankWithHttpInfo

> ApiResponse<RerankResponse> capabilitiesRerankWithHttpInfo(rerankRequest)

Order documents by relevance to a query — a cross-encoder, no language model.

The Cohere / Jina rerank shape, served BY PROXY: the gateway forwards to the reranker it is pointed at — the &#x60;reranker&#x60; container started under Settings › Runtime (Text Embeddings Inference with &#x60;BAAI/bge-reranker-v2-m3&#x60;, loopback-only), or the server &#x60;capabilities.rerank&#x60; names — through the adapter that speaks its wire, and validates the answer against the contract before it leaves (a wrong shape is 502 &#x60;bad_shape&#x60;, never a bad order). &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the gateway&#39;s own latency record before dialling. 404 &#x60;no_provider&#x60; until a provider is configured; 503 &#x60;provider_unavailable&#x60; when it does not answer. &#x60;GET /v1/capabilities&#x60; lists it only while configured. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.CapabilitiesApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        CapabilitiesApi apiInstance = new CapabilitiesApi(defaultClient);
        RerankRequest rerankRequest = new RerankRequest(); // RerankRequest | 
        try {
            ApiResponse<RerankResponse> response = apiInstance.capabilitiesRerankWithHttpInfo(rerankRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling CapabilitiesApi#capabilitiesRerank");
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
| **rerankRequest** | [**RerankRequest**](RerankRequest.md)|  | |

### Return type

ApiResponse<[**RerankResponse**](RerankResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The documents&#39; indexes, best first. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | No reranker is configured (&#x60;no_provider&#x60;), or the model asked for is not the one served (&#x60;model_not_found&#x60;). |  -  |
| **502** | The provider answered but not in the contract&#39;s shape (&#x60;bad_shape&#x60;) or with an error (&#x60;provider_error&#x60;). |  -  |
| **503** | The provider did not answer (&#x60;provider_unavailable&#x60;) or the budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60; and &#x60;budgetMs&#x60;). |  -  |

