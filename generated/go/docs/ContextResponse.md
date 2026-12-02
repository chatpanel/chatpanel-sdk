# ContextResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Query** | Pointer to **string** |  | [optional] 
**Chunks** | [**[]ContextChunk**](ContextChunk.md) |  | 
**Tokens** | **int32** |  | 
**Dropped** | Pointer to **[]string** | Ranked passages that did not fit max_tokens. | [optional] 
**Providers** | [**map[string]ContextResponseProvidersValue**](ContextResponseProvidersValue.md) |  | 
**Reranked** | Pointer to **bool** |  | [optional] 
**Ms** | Pointer to **float32** |  | [optional] 

## Methods

### NewContextResponse

`func NewContextResponse(chunks []ContextChunk, tokens int32, providers map[string]ContextResponseProvidersValue, ) *ContextResponse`

NewContextResponse instantiates a new ContextResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextResponseWithDefaults

`func NewContextResponseWithDefaults() *ContextResponse`

NewContextResponseWithDefaults instantiates a new ContextResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetQuery

`func (o *ContextResponse) GetQuery() string`

GetQuery returns the Query field if non-nil, zero value otherwise.

### GetQueryOk

`func (o *ContextResponse) GetQueryOk() (*string, bool)`

GetQueryOk returns a tuple with the Query field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQuery

`func (o *ContextResponse) SetQuery(v string)`

SetQuery sets Query field to given value.

### HasQuery

`func (o *ContextResponse) HasQuery() bool`

HasQuery returns a boolean if a field has been set.

### GetChunks

`func (o *ContextResponse) GetChunks() []ContextChunk`

GetChunks returns the Chunks field if non-nil, zero value otherwise.

### GetChunksOk

`func (o *ContextResponse) GetChunksOk() (*[]ContextChunk, bool)`

GetChunksOk returns a tuple with the Chunks field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChunks

`func (o *ContextResponse) SetChunks(v []ContextChunk)`

SetChunks sets Chunks field to given value.


### GetTokens

`func (o *ContextResponse) GetTokens() int32`

GetTokens returns the Tokens field if non-nil, zero value otherwise.

### GetTokensOk

`func (o *ContextResponse) GetTokensOk() (*int32, bool)`

GetTokensOk returns a tuple with the Tokens field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTokens

`func (o *ContextResponse) SetTokens(v int32)`

SetTokens sets Tokens field to given value.


### GetDropped

`func (o *ContextResponse) GetDropped() []string`

GetDropped returns the Dropped field if non-nil, zero value otherwise.

### GetDroppedOk

`func (o *ContextResponse) GetDroppedOk() (*[]string, bool)`

GetDroppedOk returns a tuple with the Dropped field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDropped

`func (o *ContextResponse) SetDropped(v []string)`

SetDropped sets Dropped field to given value.

### HasDropped

`func (o *ContextResponse) HasDropped() bool`

HasDropped returns a boolean if a field has been set.

### GetProviders

`func (o *ContextResponse) GetProviders() map[string]ContextResponseProvidersValue`

GetProviders returns the Providers field if non-nil, zero value otherwise.

### GetProvidersOk

`func (o *ContextResponse) GetProvidersOk() (*map[string]ContextResponseProvidersValue, bool)`

GetProvidersOk returns a tuple with the Providers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProviders

`func (o *ContextResponse) SetProviders(v map[string]ContextResponseProvidersValue)`

SetProviders sets Providers field to given value.


### GetReranked

`func (o *ContextResponse) GetReranked() bool`

GetReranked returns the Reranked field if non-nil, zero value otherwise.

### GetRerankedOk

`func (o *ContextResponse) GetRerankedOk() (*bool, bool)`

GetRerankedOk returns a tuple with the Reranked field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReranked

`func (o *ContextResponse) SetReranked(v bool)`

SetReranked sets Reranked field to given value.

### HasReranked

`func (o *ContextResponse) HasReranked() bool`

HasReranked returns a boolean if a field has been set.

### GetMs

`func (o *ContextResponse) GetMs() float32`

GetMs returns the Ms field if non-nil, zero value otherwise.

### GetMsOk

`func (o *ContextResponse) GetMsOk() (*float32, bool)`

GetMsOk returns a tuple with the Ms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMs

`func (o *ContextResponse) SetMs(v float32)`

SetMs sets Ms field to given value.

### HasMs

`func (o *ContextResponse) HasMs() bool`

HasMs returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


