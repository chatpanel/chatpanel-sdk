# ChatPanel.Sdk.Api.DestinationsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**DestinationsAdd**](DestinationsApi.md#destinationsadd) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten. |
| [**DestinationsDelete**](DestinationsApi.md#destinationsdelete) | **DELETE** /v1/destinations/{id} | Remove one destination. |
| [**DestinationsGet**](DestinationsApi.md#destinationsget) | **GET** /v1/destinations/{id} | One destination. Never a key. |
| [**DestinationsList**](DestinationsApi.md#destinationslist) | **GET** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key. |
| [**DestinationsUpdate**](DestinationsApi.md#destinationsupdate) | **PUT** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it. |

<a id="destinationsadd"></a>
# **DestinationsAdd**
> DestinationSaved DestinationsAdd (DestinationInput destinationInput)

Add one destination. A name already in use is refused (409), never overwritten.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **destinationInput** | [**DestinationInput**](DestinationInput.md) |  |  |

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | The destination as saved. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="destinationsdelete"></a>
# **DestinationsDelete**
> DestinationsDelete200Response DestinationsDelete (string id)

Remove one destination.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). |  |

### Return type

[**DestinationsDelete200Response**](DestinationsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Removed. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="destinationsget"></a>
# **DestinationsGet**
> DestinationsGet200Response DestinationsGet (string id)

One destination. Never a key.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). |  |

### Return type

[**DestinationsGet200Response**](DestinationsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The destination. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="destinationslist"></a>
# **DestinationsList**
> DestinationList DestinationsList ()

The gateway's own models — every API provider and local agent it can route a turn to. Never a key.

Each API destination says `hasKey` in place of its key, which is write-only. Edit them one at a time with `PUT`/`DELETE /v1/destinations/{id}` — never by replacing the whole list, so a client never deletes what another added. 


### Parameters
This endpoint does not need any parameter.
### Return type

[**DestinationList**](DestinationList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The destinations. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="destinationsupdate"></a>
# **DestinationsUpdate**
> DestinationSaved DestinationsUpdate (string id, DestinationInput destinationInput)

Change one destination; an `id` in the body different from the path renames it.

The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new `apiKey` and the key is dropped (`keyDropped: true`) — it was given for that host and is never sent to another. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). |  |
| **destinationInput** | [**DestinationInput**](DestinationInput.md) |  |  |

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The destination as saved. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

