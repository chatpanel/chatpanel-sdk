# KbScoreRequestKnownInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Values** | Pointer to [**[]KbKnownValue**](KbKnownValue.md) | Every value the documents state; &#x60;[]&#x60; when they state none. | [optional] 
**Not** | Pointer to [**[]KbKnownValue**](KbKnownValue.md) | Values looked at and found wrong. | [optional] 

## Methods

### NewKbScoreRequestKnownInner

`func NewKbScoreRequestKnownInner(id string, ) *KbScoreRequestKnownInner`

NewKbScoreRequestKnownInner instantiates a new KbScoreRequestKnownInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbScoreRequestKnownInnerWithDefaults

`func NewKbScoreRequestKnownInnerWithDefaults() *KbScoreRequestKnownInner`

NewKbScoreRequestKnownInnerWithDefaults instantiates a new KbScoreRequestKnownInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbScoreRequestKnownInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbScoreRequestKnownInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbScoreRequestKnownInner) SetId(v string)`

SetId sets Id field to given value.


### GetValues

`func (o *KbScoreRequestKnownInner) GetValues() []KbKnownValue`

GetValues returns the Values field if non-nil, zero value otherwise.

### GetValuesOk

`func (o *KbScoreRequestKnownInner) GetValuesOk() (*[]KbKnownValue, bool)`

GetValuesOk returns a tuple with the Values field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValues

`func (o *KbScoreRequestKnownInner) SetValues(v []KbKnownValue)`

SetValues sets Values field to given value.

### HasValues

`func (o *KbScoreRequestKnownInner) HasValues() bool`

HasValues returns a boolean if a field has been set.

### GetNot

`func (o *KbScoreRequestKnownInner) GetNot() []KbKnownValue`

GetNot returns the Not field if non-nil, zero value otherwise.

### GetNotOk

`func (o *KbScoreRequestKnownInner) GetNotOk() (*[]KbKnownValue, bool)`

GetNotOk returns a tuple with the Not field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNot

`func (o *KbScoreRequestKnownInner) SetNot(v []KbKnownValue)`

SetNot sets Not field to given value.

### HasNot

`func (o *KbScoreRequestKnownInner) HasNot() bool`

HasNot returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


