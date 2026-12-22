# KeptAudioRemoved

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | Pointer to **bool** |  | [optional] 
**Removed** | **int32** | Sessions deleted. | 
**Failed** | **int32** | Sessions that could not be deleted; tried again at the next deletion or sweep. | 
**Recording** | **int32** | Sessions still recording; deleted when they end. | 

## Methods

### NewKeptAudioRemoved

`func NewKeptAudioRemoved(removed int32, failed int32, recording int32, ) *KeptAudioRemoved`

NewKeptAudioRemoved instantiates a new KeptAudioRemoved object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKeptAudioRemovedWithDefaults

`func NewKeptAudioRemovedWithDefaults() *KeptAudioRemoved`

NewKeptAudioRemovedWithDefaults instantiates a new KeptAudioRemoved object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *KeptAudioRemoved) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *KeptAudioRemoved) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *KeptAudioRemoved) SetOk(v bool)`

SetOk sets Ok field to given value.

### HasOk

`func (o *KeptAudioRemoved) HasOk() bool`

HasOk returns a boolean if a field has been set.

### GetRemoved

`func (o *KeptAudioRemoved) GetRemoved() int32`

GetRemoved returns the Removed field if non-nil, zero value otherwise.

### GetRemovedOk

`func (o *KeptAudioRemoved) GetRemovedOk() (*int32, bool)`

GetRemovedOk returns a tuple with the Removed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRemoved

`func (o *KeptAudioRemoved) SetRemoved(v int32)`

SetRemoved sets Removed field to given value.


### GetFailed

`func (o *KeptAudioRemoved) GetFailed() int32`

GetFailed returns the Failed field if non-nil, zero value otherwise.

### GetFailedOk

`func (o *KeptAudioRemoved) GetFailedOk() (*int32, bool)`

GetFailedOk returns a tuple with the Failed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFailed

`func (o *KeptAudioRemoved) SetFailed(v int32)`

SetFailed sets Failed field to given value.


### GetRecording

`func (o *KeptAudioRemoved) GetRecording() int32`

GetRecording returns the Recording field if non-nil, zero value otherwise.

### GetRecordingOk

`func (o *KeptAudioRemoved) GetRecordingOk() (*int32, bool)`

GetRecordingOk returns a tuple with the Recording field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRecording

`func (o *KeptAudioRemoved) SetRecording(v int32)`

SetRecording sets Recording field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


