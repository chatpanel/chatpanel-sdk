# KbScoreRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Known** | [**[]KbScoreRequestKnownInner**](KbScoreRequestKnownInner.md) | The answers a person has checked, one entry a field. | 
**Fields** | [**[]KbExtractResult**](KbExtractResult.md) | What &#x60;knowledge.extract&#x60; returned. | 
**Before** | Pointer to [**KbScore**](KbScore.md) |  | [optional] 

## Methods

### NewKbScoreRequest

`func NewKbScoreRequest(known []KbScoreRequestKnownInner, fields []KbExtractResult, ) *KbScoreRequest`

NewKbScoreRequest instantiates a new KbScoreRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbScoreRequestWithDefaults

`func NewKbScoreRequestWithDefaults() *KbScoreRequest`

NewKbScoreRequestWithDefaults instantiates a new KbScoreRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKnown

`func (o *KbScoreRequest) GetKnown() []KbScoreRequestKnownInner`

GetKnown returns the Known field if non-nil, zero value otherwise.

### GetKnownOk

`func (o *KbScoreRequest) GetKnownOk() (*[]KbScoreRequestKnownInner, bool)`

GetKnownOk returns a tuple with the Known field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKnown

`func (o *KbScoreRequest) SetKnown(v []KbScoreRequestKnownInner)`

SetKnown sets Known field to given value.


### GetFields

`func (o *KbScoreRequest) GetFields() []KbExtractResult`

GetFields returns the Fields field if non-nil, zero value otherwise.

### GetFieldsOk

`func (o *KbScoreRequest) GetFieldsOk() (*[]KbExtractResult, bool)`

GetFieldsOk returns a tuple with the Fields field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFields

`func (o *KbScoreRequest) SetFields(v []KbExtractResult)`

SetFields sets Fields field to given value.


### GetBefore

`func (o *KbScoreRequest) GetBefore() KbScore`

GetBefore returns the Before field if non-nil, zero value otherwise.

### GetBeforeOk

`func (o *KbScoreRequest) GetBeforeOk() (*KbScore, bool)`

GetBeforeOk returns a tuple with the Before field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBefore

`func (o *KbScoreRequest) SetBefore(v KbScore)`

SetBefore sets Before field to given value.

### HasBefore

`func (o *KbScoreRequest) HasBefore() bool`

HasBefore returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


