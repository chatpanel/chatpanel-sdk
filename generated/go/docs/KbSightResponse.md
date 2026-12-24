# KbSightResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Sight** | [**KbSight**](KbSight.md) |  | 
**By** | **string** | The model that would be asked now; &#39;&#39; when none can. | 
**Waiting** | **int32** | Pages still to be shown to it. | 

## Methods

### NewKbSightResponse

`func NewKbSightResponse(sight KbSight, by string, waiting int32, ) *KbSightResponse`

NewKbSightResponse instantiates a new KbSightResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbSightResponseWithDefaults

`func NewKbSightResponseWithDefaults() *KbSightResponse`

NewKbSightResponseWithDefaults instantiates a new KbSightResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSight

`func (o *KbSightResponse) GetSight() KbSight`

GetSight returns the Sight field if non-nil, zero value otherwise.

### GetSightOk

`func (o *KbSightResponse) GetSightOk() (*KbSight, bool)`

GetSightOk returns a tuple with the Sight field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSight

`func (o *KbSightResponse) SetSight(v KbSight)`

SetSight sets Sight field to given value.


### GetBy

`func (o *KbSightResponse) GetBy() string`

GetBy returns the By field if non-nil, zero value otherwise.

### GetByOk

`func (o *KbSightResponse) GetByOk() (*string, bool)`

GetByOk returns a tuple with the By field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBy

`func (o *KbSightResponse) SetBy(v string)`

SetBy sets By field to given value.


### GetWaiting

`func (o *KbSightResponse) GetWaiting() int32`

GetWaiting returns the Waiting field if non-nil, zero value otherwise.

### GetWaitingOk

`func (o *KbSightResponse) GetWaitingOk() (*int32, bool)`

GetWaitingOk returns a tuple with the Waiting field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWaiting

`func (o *KbSightResponse) SetWaiting(v int32)`

SetWaiting sets Waiting field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


