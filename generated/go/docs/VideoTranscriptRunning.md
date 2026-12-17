# VideoTranscriptRunning

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Running** | **bool** |  | 
**Message** | **string** | How far it is, as a sentence to pass on. | 
**Progress** | Pointer to [**VideoProgress**](VideoProgress.md) |  | [optional] 

## Methods

### NewVideoTranscriptRunning

`func NewVideoTranscriptRunning(running bool, message string, ) *VideoTranscriptRunning`

NewVideoTranscriptRunning instantiates a new VideoTranscriptRunning object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewVideoTranscriptRunningWithDefaults

`func NewVideoTranscriptRunningWithDefaults() *VideoTranscriptRunning`

NewVideoTranscriptRunningWithDefaults instantiates a new VideoTranscriptRunning object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetRunning

`func (o *VideoTranscriptRunning) GetRunning() bool`

GetRunning returns the Running field if non-nil, zero value otherwise.

### GetRunningOk

`func (o *VideoTranscriptRunning) GetRunningOk() (*bool, bool)`

GetRunningOk returns a tuple with the Running field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRunning

`func (o *VideoTranscriptRunning) SetRunning(v bool)`

SetRunning sets Running field to given value.


### GetMessage

`func (o *VideoTranscriptRunning) GetMessage() string`

GetMessage returns the Message field if non-nil, zero value otherwise.

### GetMessageOk

`func (o *VideoTranscriptRunning) GetMessageOk() (*string, bool)`

GetMessageOk returns a tuple with the Message field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMessage

`func (o *VideoTranscriptRunning) SetMessage(v string)`

SetMessage sets Message field to given value.


### GetProgress

`func (o *VideoTranscriptRunning) GetProgress() VideoProgress`

GetProgress returns the Progress field if non-nil, zero value otherwise.

### GetProgressOk

`func (o *VideoTranscriptRunning) GetProgressOk() (*VideoProgress, bool)`

GetProgressOk returns a tuple with the Progress field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProgress

`func (o *VideoTranscriptRunning) SetProgress(v VideoProgress)`

SetProgress sets Progress field to given value.

### HasProgress

`func (o *VideoTranscriptRunning) HasProgress() bool`

HasProgress returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


