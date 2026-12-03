# DestinationInput

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes. | 
**Type** | Pointer to **string** |  | [optional] [default to "api"]
**Models** | Pointer to [**DestinationInputModels**](DestinationInputModels.md) |  | [optional] 
**BaseUrl** | Pointer to **string** | api: required, http(s). | [optional] 
**Protocol** | Pointer to **string** |  | [optional] [default to "openai"]
**ApiKey** | Pointer to **string** | api: write-only. Leave out to keep the saved one (same address only). | [optional] 
**Agent** | Pointer to **string** |  | [optional] 

## Methods

### NewDestinationInput

`func NewDestinationInput(id string, ) *DestinationInput`

NewDestinationInput instantiates a new DestinationInput object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDestinationInputWithDefaults

`func NewDestinationInputWithDefaults() *DestinationInput`

NewDestinationInputWithDefaults instantiates a new DestinationInput object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *DestinationInput) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *DestinationInput) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *DestinationInput) SetId(v string)`

SetId sets Id field to given value.


### GetType

`func (o *DestinationInput) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *DestinationInput) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *DestinationInput) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *DestinationInput) HasType() bool`

HasType returns a boolean if a field has been set.

### GetModels

`func (o *DestinationInput) GetModels() DestinationInputModels`

GetModels returns the Models field if non-nil, zero value otherwise.

### GetModelsOk

`func (o *DestinationInput) GetModelsOk() (*DestinationInputModels, bool)`

GetModelsOk returns a tuple with the Models field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModels

`func (o *DestinationInput) SetModels(v DestinationInputModels)`

SetModels sets Models field to given value.

### HasModels

`func (o *DestinationInput) HasModels() bool`

HasModels returns a boolean if a field has been set.

### GetBaseUrl

`func (o *DestinationInput) GetBaseUrl() string`

GetBaseUrl returns the BaseUrl field if non-nil, zero value otherwise.

### GetBaseUrlOk

`func (o *DestinationInput) GetBaseUrlOk() (*string, bool)`

GetBaseUrlOk returns a tuple with the BaseUrl field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBaseUrl

`func (o *DestinationInput) SetBaseUrl(v string)`

SetBaseUrl sets BaseUrl field to given value.

### HasBaseUrl

`func (o *DestinationInput) HasBaseUrl() bool`

HasBaseUrl returns a boolean if a field has been set.

### GetProtocol

`func (o *DestinationInput) GetProtocol() string`

GetProtocol returns the Protocol field if non-nil, zero value otherwise.

### GetProtocolOk

`func (o *DestinationInput) GetProtocolOk() (*string, bool)`

GetProtocolOk returns a tuple with the Protocol field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProtocol

`func (o *DestinationInput) SetProtocol(v string)`

SetProtocol sets Protocol field to given value.

### HasProtocol

`func (o *DestinationInput) HasProtocol() bool`

HasProtocol returns a boolean if a field has been set.

### GetApiKey

`func (o *DestinationInput) GetApiKey() string`

GetApiKey returns the ApiKey field if non-nil, zero value otherwise.

### GetApiKeyOk

`func (o *DestinationInput) GetApiKeyOk() (*string, bool)`

GetApiKeyOk returns a tuple with the ApiKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApiKey

`func (o *DestinationInput) SetApiKey(v string)`

SetApiKey sets ApiKey field to given value.

### HasApiKey

`func (o *DestinationInput) HasApiKey() bool`

HasApiKey returns a boolean if a field has been set.

### GetAgent

`func (o *DestinationInput) GetAgent() string`

GetAgent returns the Agent field if non-nil, zero value otherwise.

### GetAgentOk

`func (o *DestinationInput) GetAgentOk() (*string, bool)`

GetAgentOk returns a tuple with the Agent field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgent

`func (o *DestinationInput) SetAgent(v string)`

SetAgent sets Agent field to given value.

### HasAgent

`func (o *DestinationInput) HasAgent() bool`

HasAgent returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


