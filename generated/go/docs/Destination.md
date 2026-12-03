# Destination

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | Its name (\&quot;Example AI\&quot;, \&quot;claude\&quot;). | 
**Type** | **string** |  | 
**Models** | **[]string** |  | 
**BaseUrl** | Pointer to **string** | api: the provider&#39;s base URL. | [optional] 
**Protocol** | Pointer to **string** | api: the API shape it speaks. | [optional] 
**HasKey** | Pointer to **bool** | api: a key is saved. | [optional] 
**Agent** | Pointer to **string** | agent: the bridge agent that runs it. | [optional] 
**Service** | Pointer to **string** | Set when an engine the Runtime started serves it. | [optional] 
**FromEndpoint** | Pointer to **bool** | Made from a panel endpoint; deleting that endpoint removes it. | [optional] 
**EndpointId** | Pointer to **string** |  | [optional] 

## Methods

### NewDestination

`func NewDestination(id string, type_ string, models []string, ) *Destination`

NewDestination instantiates a new Destination object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDestinationWithDefaults

`func NewDestinationWithDefaults() *Destination`

NewDestinationWithDefaults instantiates a new Destination object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Destination) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Destination) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Destination) SetId(v string)`

SetId sets Id field to given value.


### GetType

`func (o *Destination) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *Destination) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *Destination) SetType(v string)`

SetType sets Type field to given value.


### GetModels

`func (o *Destination) GetModels() []string`

GetModels returns the Models field if non-nil, zero value otherwise.

### GetModelsOk

`func (o *Destination) GetModelsOk() (*[]string, bool)`

GetModelsOk returns a tuple with the Models field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModels

`func (o *Destination) SetModels(v []string)`

SetModels sets Models field to given value.


### GetBaseUrl

`func (o *Destination) GetBaseUrl() string`

GetBaseUrl returns the BaseUrl field if non-nil, zero value otherwise.

### GetBaseUrlOk

`func (o *Destination) GetBaseUrlOk() (*string, bool)`

GetBaseUrlOk returns a tuple with the BaseUrl field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBaseUrl

`func (o *Destination) SetBaseUrl(v string)`

SetBaseUrl sets BaseUrl field to given value.

### HasBaseUrl

`func (o *Destination) HasBaseUrl() bool`

HasBaseUrl returns a boolean if a field has been set.

### GetProtocol

`func (o *Destination) GetProtocol() string`

GetProtocol returns the Protocol field if non-nil, zero value otherwise.

### GetProtocolOk

`func (o *Destination) GetProtocolOk() (*string, bool)`

GetProtocolOk returns a tuple with the Protocol field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProtocol

`func (o *Destination) SetProtocol(v string)`

SetProtocol sets Protocol field to given value.

### HasProtocol

`func (o *Destination) HasProtocol() bool`

HasProtocol returns a boolean if a field has been set.

### GetHasKey

`func (o *Destination) GetHasKey() bool`

GetHasKey returns the HasKey field if non-nil, zero value otherwise.

### GetHasKeyOk

`func (o *Destination) GetHasKeyOk() (*bool, bool)`

GetHasKeyOk returns a tuple with the HasKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHasKey

`func (o *Destination) SetHasKey(v bool)`

SetHasKey sets HasKey field to given value.

### HasHasKey

`func (o *Destination) HasHasKey() bool`

HasHasKey returns a boolean if a field has been set.

### GetAgent

`func (o *Destination) GetAgent() string`

GetAgent returns the Agent field if non-nil, zero value otherwise.

### GetAgentOk

`func (o *Destination) GetAgentOk() (*string, bool)`

GetAgentOk returns a tuple with the Agent field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgent

`func (o *Destination) SetAgent(v string)`

SetAgent sets Agent field to given value.

### HasAgent

`func (o *Destination) HasAgent() bool`

HasAgent returns a boolean if a field has been set.

### GetService

`func (o *Destination) GetService() string`

GetService returns the Service field if non-nil, zero value otherwise.

### GetServiceOk

`func (o *Destination) GetServiceOk() (*string, bool)`

GetServiceOk returns a tuple with the Service field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetService

`func (o *Destination) SetService(v string)`

SetService sets Service field to given value.

### HasService

`func (o *Destination) HasService() bool`

HasService returns a boolean if a field has been set.

### GetFromEndpoint

`func (o *Destination) GetFromEndpoint() bool`

GetFromEndpoint returns the FromEndpoint field if non-nil, zero value otherwise.

### GetFromEndpointOk

`func (o *Destination) GetFromEndpointOk() (*bool, bool)`

GetFromEndpointOk returns a tuple with the FromEndpoint field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFromEndpoint

`func (o *Destination) SetFromEndpoint(v bool)`

SetFromEndpoint sets FromEndpoint field to given value.

### HasFromEndpoint

`func (o *Destination) HasFromEndpoint() bool`

HasFromEndpoint returns a boolean if a field has been set.

### GetEndpointId

`func (o *Destination) GetEndpointId() string`

GetEndpointId returns the EndpointId field if non-nil, zero value otherwise.

### GetEndpointIdOk

`func (o *Destination) GetEndpointIdOk() (*string, bool)`

GetEndpointIdOk returns a tuple with the EndpointId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEndpointId

`func (o *Destination) SetEndpointId(v string)`

SetEndpointId sets EndpointId field to given value.

### HasEndpointId

`func (o *Destination) HasEndpointId() bool`

HasEndpointId returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


