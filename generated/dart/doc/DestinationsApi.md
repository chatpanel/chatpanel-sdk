# chatpanel.api.DestinationsApi

## Load the API package
```dart
import 'package:chatpanel/api.dart';
```

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**destinationsAdd**](DestinationsApi.md#destinationsadd) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten.
[**destinationsDelete**](DestinationsApi.md#destinationsdelete) | **DELETE** /v1/destinations/{id} | Remove one destination.
[**destinationsGet**](DestinationsApi.md#destinationsget) | **GET** /v1/destinations/{id} | One destination. Never a key.
[**destinationsList**](DestinationsApi.md#destinationslist) | **GET** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key.
[**destinationsUpdate**](DestinationsApi.md#destinationsupdate) | **PUT** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it.


# **destinationsAdd**
> DestinationSaved destinationsAdd(destinationInput)

Add one destination. A name already in use is refused (409), never overwritten.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getDestinationsApi();
final DestinationInput destinationInput = ; // DestinationInput | 

try {
    final response = api.destinationsAdd(destinationInput);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DestinationsApi->destinationsAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **destinationInput** | [**DestinationInput**](DestinationInput.md)|  | 

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **destinationsDelete**
> DestinationsDelete200Response destinationsDelete(id)

Remove one destination.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getDestinationsApi();
final String id = id_example; // String | The destination's name, URL-encoded (\"Example%20AI\").

try {
    final response = api.destinationsDelete(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DestinationsApi->destinationsDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The destination's name, URL-encoded (\"Example%20AI\"). | 

### Return type

[**DestinationsDelete200Response**](DestinationsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **destinationsGet**
> DestinationsGet200Response destinationsGet(id)

One destination. Never a key.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getDestinationsApi();
final String id = id_example; // String | The destination's name, URL-encoded (\"Example%20AI\").

try {
    final response = api.destinationsGet(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DestinationsApi->destinationsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The destination's name, URL-encoded (\"Example%20AI\"). | 

### Return type

[**DestinationsGet200Response**](DestinationsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **destinationsList**
> DestinationList destinationsList()

The gateway's own models — every API provider and local agent it can route a turn to. Never a key.

Each API destination says `hasKey` in place of its key, which is write-only. Edit them one at a time with `PUT`/`DELETE /v1/destinations/{id}` — never by replacing the whole list, so a client never deletes what another added. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getDestinationsApi();

try {
    final response = api.destinationsList();
    print(response);
} on DioException catch (e) {
    print('Exception when calling DestinationsApi->destinationsList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**DestinationList**](DestinationList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **destinationsUpdate**
> DestinationSaved destinationsUpdate(id, destinationInput)

Change one destination; an `id` in the body different from the path renames it.

The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new `apiKey` and the key is dropped (`keyDropped: true`) — it was given for that host and is never sent to another. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getDestinationsApi();
final String id = id_example; // String | The destination's name, URL-encoded (\"Example%20AI\").
final DestinationInput destinationInput = ; // DestinationInput | 

try {
    final response = api.destinationsUpdate(id, destinationInput);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DestinationsApi->destinationsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The destination's name, URL-encoded (\"Example%20AI\"). | 
 **destinationInput** | [**DestinationInput**](DestinationInput.md)|  | 

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

