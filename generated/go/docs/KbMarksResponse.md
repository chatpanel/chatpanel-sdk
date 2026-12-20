# KbMarksResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Changed** | **[]string** | Document ids. | 
**Missing** | **[]string** | Ids and addresses that name no document here. | 
**Kb** | Pointer to [**KbStatus**](KbStatus.md) |  | [optional] 

## Methods

### NewKbMarksResponse

`func NewKbMarksResponse(changed []string, missing []string, ) *KbMarksResponse`

NewKbMarksResponse instantiates a new KbMarksResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbMarksResponseWithDefaults

`func NewKbMarksResponseWithDefaults() *KbMarksResponse`

NewKbMarksResponseWithDefaults instantiates a new KbMarksResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetChanged

`func (o *KbMarksResponse) GetChanged() []string`

GetChanged returns the Changed field if non-nil, zero value otherwise.

### GetChangedOk

`func (o *KbMarksResponse) GetChangedOk() (*[]string, bool)`

GetChangedOk returns a tuple with the Changed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChanged

`func (o *KbMarksResponse) SetChanged(v []string)`

SetChanged sets Changed field to given value.


### GetMissing

`func (o *KbMarksResponse) GetMissing() []string`

GetMissing returns the Missing field if non-nil, zero value otherwise.

### GetMissingOk

`func (o *KbMarksResponse) GetMissingOk() (*[]string, bool)`

GetMissingOk returns a tuple with the Missing field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMissing

`func (o *KbMarksResponse) SetMissing(v []string)`

SetMissing sets Missing field to given value.


### GetKb

`func (o *KbMarksResponse) GetKb() KbStatus`

GetKb returns the Kb field if non-nil, zero value otherwise.

### GetKbOk

`func (o *KbMarksResponse) GetKbOk() (*KbStatus, bool)`

GetKbOk returns a tuple with the Kb field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKb

`func (o *KbMarksResponse) SetKb(v KbStatus)`

SetKb sets Kb field to given value.

### HasKb

`func (o *KbMarksResponse) HasKb() bool`

HasKb returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


