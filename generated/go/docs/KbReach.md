# KbReach

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Others** | [**[]KbReachPart**](KbReachPart.md) | Parts set out for other cases only: not searched, and no value is taken from them. | 
**Sometimes** | [**[]KbReachPart**](KbReachPart.md) | Parts that hold on a condition: a value from one carries it in &#x60;when&#x60;. | 

## Methods

### NewKbReach

`func NewKbReach(others []KbReachPart, sometimes []KbReachPart, ) *KbReach`

NewKbReach instantiates a new KbReach object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbReachWithDefaults

`func NewKbReachWithDefaults() *KbReach`

NewKbReachWithDefaults instantiates a new KbReach object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOthers

`func (o *KbReach) GetOthers() []KbReachPart`

GetOthers returns the Others field if non-nil, zero value otherwise.

### GetOthersOk

`func (o *KbReach) GetOthersOk() (*[]KbReachPart, bool)`

GetOthersOk returns a tuple with the Others field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOthers

`func (o *KbReach) SetOthers(v []KbReachPart)`

SetOthers sets Others field to given value.


### GetSometimes

`func (o *KbReach) GetSometimes() []KbReachPart`

GetSometimes returns the Sometimes field if non-nil, zero value otherwise.

### GetSometimesOk

`func (o *KbReach) GetSometimesOk() (*[]KbReachPart, bool)`

GetSometimesOk returns a tuple with the Sometimes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSometimes

`func (o *KbReach) SetSometimes(v []KbReachPart)`

SetSometimes sets Sometimes field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


