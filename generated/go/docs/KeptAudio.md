# KeptAudio

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Count** | **int32** | Sessions kept. | 
**Bytes** | **int64** | Their size on disk. | 
**Folder** | **string** | Where they are, on this computer. | 
**Open** | **int32** | Kept sessions still being recorded. | 
**Forgets** | Pointer to **bool** | This gateway can delete one meeting&#39;s audio (0.238.0+). | [optional] 
**Sessions** | [**[]KeptAudioSessionsInner**](KeptAudioSessionsInner.md) | Newest first (at most 200). | 

## Methods

### NewKeptAudio

`func NewKeptAudio(count int32, bytes int64, folder string, open int32, sessions []KeptAudioSessionsInner, ) *KeptAudio`

NewKeptAudio instantiates a new KeptAudio object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKeptAudioWithDefaults

`func NewKeptAudioWithDefaults() *KeptAudio`

NewKeptAudioWithDefaults instantiates a new KeptAudio object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetCount

`func (o *KeptAudio) GetCount() int32`

GetCount returns the Count field if non-nil, zero value otherwise.

### GetCountOk

`func (o *KeptAudio) GetCountOk() (*int32, bool)`

GetCountOk returns a tuple with the Count field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCount

`func (o *KeptAudio) SetCount(v int32)`

SetCount sets Count field to given value.


### GetBytes

`func (o *KeptAudio) GetBytes() int64`

GetBytes returns the Bytes field if non-nil, zero value otherwise.

### GetBytesOk

`func (o *KeptAudio) GetBytesOk() (*int64, bool)`

GetBytesOk returns a tuple with the Bytes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBytes

`func (o *KeptAudio) SetBytes(v int64)`

SetBytes sets Bytes field to given value.


### GetFolder

`func (o *KeptAudio) GetFolder() string`

GetFolder returns the Folder field if non-nil, zero value otherwise.

### GetFolderOk

`func (o *KeptAudio) GetFolderOk() (*string, bool)`

GetFolderOk returns a tuple with the Folder field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFolder

`func (o *KeptAudio) SetFolder(v string)`

SetFolder sets Folder field to given value.


### GetOpen

`func (o *KeptAudio) GetOpen() int32`

GetOpen returns the Open field if non-nil, zero value otherwise.

### GetOpenOk

`func (o *KeptAudio) GetOpenOk() (*int32, bool)`

GetOpenOk returns a tuple with the Open field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOpen

`func (o *KeptAudio) SetOpen(v int32)`

SetOpen sets Open field to given value.


### GetForgets

`func (o *KeptAudio) GetForgets() bool`

GetForgets returns the Forgets field if non-nil, zero value otherwise.

### GetForgetsOk

`func (o *KeptAudio) GetForgetsOk() (*bool, bool)`

GetForgetsOk returns a tuple with the Forgets field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetForgets

`func (o *KeptAudio) SetForgets(v bool)`

SetForgets sets Forgets field to given value.

### HasForgets

`func (o *KeptAudio) HasForgets() bool`

HasForgets returns a boolean if a field has been set.

### GetSessions

`func (o *KeptAudio) GetSessions() []KeptAudioSessionsInner`

GetSessions returns the Sessions field if non-nil, zero value otherwise.

### GetSessionsOk

`func (o *KeptAudio) GetSessionsOk() (*[]KeptAudioSessionsInner, bool)`

GetSessionsOk returns a tuple with the Sessions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSessions

`func (o *KeptAudio) SetSessions(v []KeptAudioSessionsInner)`

SetSessions sets Sessions field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


