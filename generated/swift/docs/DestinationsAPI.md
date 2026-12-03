# DestinationsAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**destinationsAdd**](DestinationsAPI.md#destinationsadd) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten.
[**destinationsDelete**](DestinationsAPI.md#destinationsdelete) | **DELETE** /v1/destinations/{id} | Remove one destination.
[**destinationsGet**](DestinationsAPI.md#destinationsget) | **GET** /v1/destinations/{id} | One destination. Never a key.
[**destinationsList**](DestinationsAPI.md#destinationslist) | **GET** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key.
[**destinationsUpdate**](DestinationsAPI.md#destinationsupdate) | **PUT** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it.


# **destinationsAdd**
```swift
    open class func destinationsAdd(destinationInput: DestinationInput, completion: @escaping (_ data: DestinationSaved?, _ error: Error?) -> Void)
```

Add one destination. A name already in use is refused (409), never overwritten.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let destinationInput = DestinationInput(id: "id_example", type: "type_example", models: DestinationInput_models(), baseUrl: "baseUrl_example", _protocol: "_protocol_example", apiKey: "apiKey_example", agent: "agent_example") // DestinationInput | 

// Add one destination. A name already in use is refused (409), never overwritten.
DestinationsAPI.destinationsAdd(destinationInput: destinationInput) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **destinationInput** | [**DestinationInput**](DestinationInput.md) |  | 

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **destinationsDelete**
```swift
    open class func destinationsDelete(id: String, completion: @escaping (_ data: DestinationsDelete200Response?, _ error: Error?) -> Void)
```

Remove one destination.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The destination's name, URL-encoded (\"Example%20AI\").

// Remove one destination.
DestinationsAPI.destinationsDelete(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | 

### Return type

[**DestinationsDelete200Response**](DestinationsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **destinationsGet**
```swift
    open class func destinationsGet(id: String, completion: @escaping (_ data: DestinationsGet200Response?, _ error: Error?) -> Void)
```

One destination. Never a key.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The destination's name, URL-encoded (\"Example%20AI\").

// One destination. Never a key.
DestinationsAPI.destinationsGet(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | 

### Return type

[**DestinationsGet200Response**](DestinationsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **destinationsList**
```swift
    open class func destinationsList(completion: @escaping (_ data: DestinationList?, _ error: Error?) -> Void)
```

The gateway's own models — every API provider and local agent it can route a turn to. Never a key.

Each API destination says `hasKey` in place of its key, which is write-only. Edit them one at a time with `PUT`/`DELETE /v1/destinations/{id}` — never by replacing the whole list, so a client never deletes what another added. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// The gateway's own models — every API provider and local agent it can route a turn to. Never a key.
DestinationsAPI.destinationsList() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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
```swift
    open class func destinationsUpdate(id: String, destinationInput: DestinationInput, completion: @escaping (_ data: DestinationSaved?, _ error: Error?) -> Void)
```

Change one destination; an `id` in the body different from the path renames it.

The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new `apiKey` and the key is dropped (`keyDropped: true`) — it was given for that host and is never sent to another. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The destination's name, URL-encoded (\"Example%20AI\").
let destinationInput = DestinationInput(id: "id_example", type: "type_example", models: DestinationInput_models(), baseUrl: "baseUrl_example", _protocol: "_protocol_example", apiKey: "apiKey_example", agent: "agent_example") // DestinationInput | 

// Change one destination; an `id` in the body different from the path renames it.
DestinationsAPI.destinationsUpdate(id: id, destinationInput: destinationInput) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | 
 **destinationInput** | [**DestinationInput**](DestinationInput.md) |  | 

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

