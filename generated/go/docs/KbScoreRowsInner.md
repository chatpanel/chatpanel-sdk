# KbScoreRowsInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Result** | **string** |  | 
**Missing** | Pointer to **[]map[string]interface{}** | &#x60;{ value, lost, why?, rank? }&#x60; for each value not given. | [optional] 
**Wrong** | Pointer to **[]interface{}** | Values given that are not among the known ones. | [optional] 

## Methods

### NewKbScoreRowsInner

`func NewKbScoreRowsInner(id string, result string, ) *KbScoreRowsInner`

NewKbScoreRowsInner instantiates a new KbScoreRowsInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbScoreRowsInnerWithDefaults

`func NewKbScoreRowsInnerWithDefaults() *KbScoreRowsInner`

NewKbScoreRowsInnerWithDefaults instantiates a new KbScoreRowsInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbScoreRowsInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbScoreRowsInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbScoreRowsInner) SetId(v string)`

SetId sets Id field to given value.


### GetResult

`func (o *KbScoreRowsInner) GetResult() string`

GetResult returns the Result field if non-nil, zero value otherwise.

### GetResultOk

`func (o *KbScoreRowsInner) GetResultOk() (*string, bool)`

GetResultOk returns a tuple with the Result field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetResult

`func (o *KbScoreRowsInner) SetResult(v string)`

SetResult sets Result field to given value.


### GetMissing

`func (o *KbScoreRowsInner) GetMissing() []map[string]interface{}`

GetMissing returns the Missing field if non-nil, zero value otherwise.

### GetMissingOk

`func (o *KbScoreRowsInner) GetMissingOk() (*[]map[string]interface{}, bool)`

GetMissingOk returns a tuple with the Missing field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMissing

`func (o *KbScoreRowsInner) SetMissing(v []map[string]interface{})`

SetMissing sets Missing field to given value.

### HasMissing

`func (o *KbScoreRowsInner) HasMissing() bool`

HasMissing returns a boolean if a field has been set.

### GetWrong

`func (o *KbScoreRowsInner) GetWrong() []interface{}`

GetWrong returns the Wrong field if non-nil, zero value otherwise.

### GetWrongOk

`func (o *KbScoreRowsInner) GetWrongOk() (*[]interface{}, bool)`

GetWrongOk returns a tuple with the Wrong field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWrong

`func (o *KbScoreRowsInner) SetWrong(v []interface{})`

SetWrong sets Wrong field to given value.

### HasWrong

`func (o *KbScoreRowsInner) HasWrong() bool`

HasWrong returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


