# ContextChunkSource

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Type** | **string** | kb, web, bedrock, gw. | 
**Provider** | **string** | The base id, the engine, the provider id. | 
**Uri** | Pointer to **string** | kb://&lt;base&gt;/&lt;passage&gt;, a web url, an s3:// location. | [optional] 
**Name** | Pointer to **string** |  | [optional] 
**Gateway** | Pointer to **string** | The other gateway that answered, when one did. | [optional] 

## Methods

### NewContextChunkSource

`func NewContextChunkSource(type_ string, provider string, ) *ContextChunkSource`

NewContextChunkSource instantiates a new ContextChunkSource object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextChunkSourceWithDefaults

`func NewContextChunkSourceWithDefaults() *ContextChunkSource`

NewContextChunkSourceWithDefaults instantiates a new ContextChunkSource object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetType

`func (o *ContextChunkSource) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *ContextChunkSource) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *ContextChunkSource) SetType(v string)`

SetType sets Type field to given value.


### GetProvider

`func (o *ContextChunkSource) GetProvider() string`

GetProvider returns the Provider field if non-nil, zero value otherwise.

### GetProviderOk

`func (o *ContextChunkSource) GetProviderOk() (*string, bool)`

GetProviderOk returns a tuple with the Provider field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProvider

`func (o *ContextChunkSource) SetProvider(v string)`

SetProvider sets Provider field to given value.


### GetUri

`func (o *ContextChunkSource) GetUri() string`

GetUri returns the Uri field if non-nil, zero value otherwise.

### GetUriOk

`func (o *ContextChunkSource) GetUriOk() (*string, bool)`

GetUriOk returns a tuple with the Uri field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUri

`func (o *ContextChunkSource) SetUri(v string)`

SetUri sets Uri field to given value.

### HasUri

`func (o *ContextChunkSource) HasUri() bool`

HasUri returns a boolean if a field has been set.

### GetName

`func (o *ContextChunkSource) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *ContextChunkSource) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *ContextChunkSource) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *ContextChunkSource) HasName() bool`

HasName returns a boolean if a field has been set.

### GetGateway

`func (o *ContextChunkSource) GetGateway() string`

GetGateway returns the Gateway field if non-nil, zero value otherwise.

### GetGatewayOk

`func (o *ContextChunkSource) GetGatewayOk() (*string, bool)`

GetGatewayOk returns a tuple with the Gateway field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGateway

`func (o *ContextChunkSource) SetGateway(v string)`

SetGateway sets Gateway field to given value.

### HasGateway

`func (o *ContextChunkSource) HasGateway() bool`

HasGateway returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


