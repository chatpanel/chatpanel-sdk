# ContextsSuggestRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | Pointer to **string** |  | [optional] 
**Title** | Pointer to **string** |  | [optional] 
**Text** | Pointer to **string** |  | [optional] 
**Limit** | Pointer to **int32** |  | [optional] [default to 3]

## Methods

### NewContextsSuggestRequest

`func NewContextsSuggestRequest() *ContextsSuggestRequest`

NewContextsSuggestRequest instantiates a new ContextsSuggestRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextsSuggestRequestWithDefaults

`func NewContextsSuggestRequestWithDefaults() *ContextsSuggestRequest`

NewContextsSuggestRequestWithDefaults instantiates a new ContextsSuggestRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *ContextsSuggestRequest) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *ContextsSuggestRequest) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *ContextsSuggestRequest) SetId(v string)`

SetId sets Id field to given value.

### HasId

`func (o *ContextsSuggestRequest) HasId() bool`

HasId returns a boolean if a field has been set.

### GetTitle

`func (o *ContextsSuggestRequest) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *ContextsSuggestRequest) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *ContextsSuggestRequest) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *ContextsSuggestRequest) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetText

`func (o *ContextsSuggestRequest) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *ContextsSuggestRequest) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *ContextsSuggestRequest) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *ContextsSuggestRequest) HasText() bool`

HasText returns a boolean if a field has been set.

### GetLimit

`func (o *ContextsSuggestRequest) GetLimit() int32`

GetLimit returns the Limit field if non-nil, zero value otherwise.

### GetLimitOk

`func (o *ContextsSuggestRequest) GetLimitOk() (*int32, bool)`

GetLimitOk returns a tuple with the Limit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLimit

`func (o *ContextsSuggestRequest) SetLimit(v int32)`

SetLimit sets Limit field to given value.

### HasLimit

`func (o *ContextsSuggestRequest) HasLimit() bool`

HasLimit returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


