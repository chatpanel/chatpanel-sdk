# VideoProgress

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Stage** | Pointer to **string** |  | [optional] 
**Seconds** | Pointer to **float32** | Seconds of the recording heard so far. | [optional] 
**Of** | Pointer to **float32** | Its length in seconds, once known. | [optional] 
**Left** | Pointer to **float32** | About how many seconds of work are left. | [optional] 

## Methods

### NewVideoProgress

`func NewVideoProgress() *VideoProgress`

NewVideoProgress instantiates a new VideoProgress object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewVideoProgressWithDefaults

`func NewVideoProgressWithDefaults() *VideoProgress`

NewVideoProgressWithDefaults instantiates a new VideoProgress object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetStage

`func (o *VideoProgress) GetStage() string`

GetStage returns the Stage field if non-nil, zero value otherwise.

### GetStageOk

`func (o *VideoProgress) GetStageOk() (*string, bool)`

GetStageOk returns a tuple with the Stage field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStage

`func (o *VideoProgress) SetStage(v string)`

SetStage sets Stage field to given value.

### HasStage

`func (o *VideoProgress) HasStage() bool`

HasStage returns a boolean if a field has been set.

### GetSeconds

`func (o *VideoProgress) GetSeconds() float32`

GetSeconds returns the Seconds field if non-nil, zero value otherwise.

### GetSecondsOk

`func (o *VideoProgress) GetSecondsOk() (*float32, bool)`

GetSecondsOk returns a tuple with the Seconds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSeconds

`func (o *VideoProgress) SetSeconds(v float32)`

SetSeconds sets Seconds field to given value.

### HasSeconds

`func (o *VideoProgress) HasSeconds() bool`

HasSeconds returns a boolean if a field has been set.

### GetOf

`func (o *VideoProgress) GetOf() float32`

GetOf returns the Of field if non-nil, zero value otherwise.

### GetOfOk

`func (o *VideoProgress) GetOfOk() (*float32, bool)`

GetOfOk returns a tuple with the Of field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOf

`func (o *VideoProgress) SetOf(v float32)`

SetOf sets Of field to given value.

### HasOf

`func (o *VideoProgress) HasOf() bool`

HasOf returns a boolean if a field has been set.

### GetLeft

`func (o *VideoProgress) GetLeft() float32`

GetLeft returns the Left field if non-nil, zero value otherwise.

### GetLeftOk

`func (o *VideoProgress) GetLeftOk() (*float32, bool)`

GetLeftOk returns a tuple with the Left field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLeft

`func (o *VideoProgress) SetLeft(v float32)`

SetLeft sets Left field to given value.

### HasLeft

`func (o *VideoProgress) HasLeft() bool`

HasLeft returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


