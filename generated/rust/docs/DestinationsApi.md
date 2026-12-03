# \DestinationsApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**destinations_add**](DestinationsApi.md#destinations_add) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten.
[**destinations_delete**](DestinationsApi.md#destinations_delete) | **DELETE** /v1/destinations/{id} | Remove one destination.
[**destinations_get**](DestinationsApi.md#destinations_get) | **GET** /v1/destinations/{id} | One destination. Never a key.
[**destinations_list**](DestinationsApi.md#destinations_list) | **GET** /v1/destinations | The gateway's own models — every API provider and local agent it can route a turn to. Never a key.
[**destinations_update**](DestinationsApi.md#destinations_update) | **PUT** /v1/destinations/{id} | Change one destination; an `id` in the body different from the path renames it.



## destinations_add

> models::DestinationSaved destinations_add(destination_input)
Add one destination. A name already in use is refused (409), never overwritten.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**destination_input** | [**DestinationInput**](DestinationInput.md) |  | [required] |

### Return type

[**models::DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## destinations_delete

> models::DestinationsDelete200Response destinations_delete(id)
Remove one destination.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The destination's name, URL-encoded (\"Example%20AI\"). | [required] |

### Return type

[**models::DestinationsDelete200Response**](destinations_delete_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## destinations_get

> models::DestinationsGet200Response destinations_get(id)
One destination. Never a key.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The destination's name, URL-encoded (\"Example%20AI\"). | [required] |

### Return type

[**models::DestinationsGet200Response**](destinations_get_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## destinations_list

> models::DestinationList destinations_list()
The gateway's own models — every API provider and local agent it can route a turn to. Never a key.

Each API destination says `hasKey` in place of its key, which is write-only. Edit them one at a time with `PUT`/`DELETE /v1/destinations/{id}` — never by replacing the whole list, so a client never deletes what another added. 

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::DestinationList**](DestinationList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## destinations_update

> models::DestinationSaved destinations_update(id, destination_input)
Change one destination; an `id` in the body different from the path renames it.

The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new `apiKey` and the key is dropped (`keyDropped: true`) — it was given for that host and is never sent to another. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The destination's name, URL-encoded (\"Example%20AI\"). | [required] |
**destination_input** | [**DestinationInput**](DestinationInput.md) |  | [required] |

### Return type

[**models::DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

