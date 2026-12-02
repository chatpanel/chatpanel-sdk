# ContextRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Query** | **string** |  | 
**Sources** | Pointer to **[]string** |  | [optional] [default to {"kb:*"}]
**Filters** | Pointer to [**KbFilters**](KbFilters.md) |  | [optional] 
**MaxTokens** | Pointer to **int32** |  | [optional] [default to 4000]
**Limit** | Pointer to **int32** |  | [optional] [default to 8]
**DeadlineMs** | Pointer to **int32** |  | [optional] [default to 4000]
**Rerank** | Pointer to **bool** |  | [optional] [default to true]

## Methods

### NewContextRequest

`func NewContextRequest(query string, ) *ContextRequest`

NewContextRequest instantiates a new ContextRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextRequestWithDefaults

`func NewContextRequestWithDefaults() *ContextRequest`

NewContextRequestWithDefaults instantiates a new ContextRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetQuery

`func (o *ContextRequest) GetQuery() string`

GetQuery returns the Query field if non-nil, zero value otherwise.

### GetQueryOk

`func (o *ContextRequest) GetQueryOk() (*string, bool)`

GetQueryOk returns a tuple with the Query field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQuery

`func (o *ContextRequest) SetQuery(v string)`

SetQuery sets Query field to given value.


### GetSources

`func (o *ContextRequest) GetSources() []string`

GetSources returns the Sources field if non-nil, zero value otherwise.

### GetSourcesOk

`func (o *ContextRequest) GetSourcesOk() (*[]string, bool)`

GetSourcesOk returns a tuple with the Sources field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSources

`func (o *ContextRequest) SetSources(v []string)`

SetSources sets Sources field to given value.

### HasSources

`func (o *ContextRequest) HasSources() bool`

HasSources returns a boolean if a field has been set.

### GetFilters

`func (o *ContextRequest) GetFilters() KbFilters`

GetFilters returns the Filters field if non-nil, zero value otherwise.

### GetFiltersOk

`func (o *ContextRequest) GetFiltersOk() (*KbFilters, bool)`

GetFiltersOk returns a tuple with the Filters field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFilters

`func (o *ContextRequest) SetFilters(v KbFilters)`

SetFilters sets Filters field to given value.

### HasFilters

`func (o *ContextRequest) HasFilters() bool`

HasFilters returns a boolean if a field has been set.

### GetMaxTokens

`func (o *ContextRequest) GetMaxTokens() int32`

GetMaxTokens returns the MaxTokens field if non-nil, zero value otherwise.

### GetMaxTokensOk

`func (o *ContextRequest) GetMaxTokensOk() (*int32, bool)`

GetMaxTokensOk returns a tuple with the MaxTokens field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMaxTokens

`func (o *ContextRequest) SetMaxTokens(v int32)`

SetMaxTokens sets MaxTokens field to given value.

### HasMaxTokens

`func (o *ContextRequest) HasMaxTokens() bool`

HasMaxTokens returns a boolean if a field has been set.

### GetLimit

`func (o *ContextRequest) GetLimit() int32`

GetLimit returns the Limit field if non-nil, zero value otherwise.

### GetLimitOk

`func (o *ContextRequest) GetLimitOk() (*int32, bool)`

GetLimitOk returns a tuple with the Limit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLimit

`func (o *ContextRequest) SetLimit(v int32)`

SetLimit sets Limit field to given value.

### HasLimit

`func (o *ContextRequest) HasLimit() bool`

HasLimit returns a boolean if a field has been set.

### GetDeadlineMs

`func (o *ContextRequest) GetDeadlineMs() int32`

GetDeadlineMs returns the DeadlineMs field if non-nil, zero value otherwise.

### GetDeadlineMsOk

`func (o *ContextRequest) GetDeadlineMsOk() (*int32, bool)`

GetDeadlineMsOk returns a tuple with the DeadlineMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDeadlineMs

`func (o *ContextRequest) SetDeadlineMs(v int32)`

SetDeadlineMs sets DeadlineMs field to given value.

### HasDeadlineMs

`func (o *ContextRequest) HasDeadlineMs() bool`

HasDeadlineMs returns a boolean if a field has been set.

### GetRerank

`func (o *ContextRequest) GetRerank() bool`

GetRerank returns the Rerank field if non-nil, zero value otherwise.

### GetRerankOk

`func (o *ContextRequest) GetRerankOk() (*bool, bool)`

GetRerankOk returns a tuple with the Rerank field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRerank

`func (o *ContextRequest) SetRerank(v bool)`

SetRerank sets Rerank field to given value.

### HasRerank

`func (o *ContextRequest) HasRerank() bool`

HasRerank returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


