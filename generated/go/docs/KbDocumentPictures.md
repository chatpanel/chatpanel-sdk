# KbDocumentPictures

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Found** | **int32** |  | 
**Described** | **int32** |  | 
**Nothing** | **int32** | Looked at, and nothing to say: a logo, a border. | 
**Failed** | **int32** |  | 
**Waiting** | **int32** |  | 
**Dropped** | **int32** | Statements left out because a figure in them is not on the page. | 
**Unread** | Pointer to **string** | The pages that ARE a picture and whose writing nobody has read: &#x60;3787-4007, 84&#x60;. | [optional] 

## Methods

### NewKbDocumentPictures

`func NewKbDocumentPictures(found int32, described int32, nothing int32, failed int32, waiting int32, dropped int32, ) *KbDocumentPictures`

NewKbDocumentPictures instantiates a new KbDocumentPictures object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbDocumentPicturesWithDefaults

`func NewKbDocumentPicturesWithDefaults() *KbDocumentPictures`

NewKbDocumentPicturesWithDefaults instantiates a new KbDocumentPictures object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetFound

`func (o *KbDocumentPictures) GetFound() int32`

GetFound returns the Found field if non-nil, zero value otherwise.

### GetFoundOk

`func (o *KbDocumentPictures) GetFoundOk() (*int32, bool)`

GetFoundOk returns a tuple with the Found field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFound

`func (o *KbDocumentPictures) SetFound(v int32)`

SetFound sets Found field to given value.


### GetDescribed

`func (o *KbDocumentPictures) GetDescribed() int32`

GetDescribed returns the Described field if non-nil, zero value otherwise.

### GetDescribedOk

`func (o *KbDocumentPictures) GetDescribedOk() (*int32, bool)`

GetDescribedOk returns a tuple with the Described field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescribed

`func (o *KbDocumentPictures) SetDescribed(v int32)`

SetDescribed sets Described field to given value.


### GetNothing

`func (o *KbDocumentPictures) GetNothing() int32`

GetNothing returns the Nothing field if non-nil, zero value otherwise.

### GetNothingOk

`func (o *KbDocumentPictures) GetNothingOk() (*int32, bool)`

GetNothingOk returns a tuple with the Nothing field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNothing

`func (o *KbDocumentPictures) SetNothing(v int32)`

SetNothing sets Nothing field to given value.


### GetFailed

`func (o *KbDocumentPictures) GetFailed() int32`

GetFailed returns the Failed field if non-nil, zero value otherwise.

### GetFailedOk

`func (o *KbDocumentPictures) GetFailedOk() (*int32, bool)`

GetFailedOk returns a tuple with the Failed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFailed

`func (o *KbDocumentPictures) SetFailed(v int32)`

SetFailed sets Failed field to given value.


### GetWaiting

`func (o *KbDocumentPictures) GetWaiting() int32`

GetWaiting returns the Waiting field if non-nil, zero value otherwise.

### GetWaitingOk

`func (o *KbDocumentPictures) GetWaitingOk() (*int32, bool)`

GetWaitingOk returns a tuple with the Waiting field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWaiting

`func (o *KbDocumentPictures) SetWaiting(v int32)`

SetWaiting sets Waiting field to given value.


### GetDropped

`func (o *KbDocumentPictures) GetDropped() int32`

GetDropped returns the Dropped field if non-nil, zero value otherwise.

### GetDroppedOk

`func (o *KbDocumentPictures) GetDroppedOk() (*int32, bool)`

GetDroppedOk returns a tuple with the Dropped field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDropped

`func (o *KbDocumentPictures) SetDropped(v int32)`

SetDropped sets Dropped field to given value.


### GetUnread

`func (o *KbDocumentPictures) GetUnread() string`

GetUnread returns the Unread field if non-nil, zero value otherwise.

### GetUnreadOk

`func (o *KbDocumentPictures) GetUnreadOk() (*string, bool)`

GetUnreadOk returns a tuple with the Unread field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnread

`func (o *KbDocumentPictures) SetUnread(v string)`

SetUnread sets Unread field to given value.

### HasUnread

`func (o *KbDocumentPictures) HasUnread() bool`

HasUnread returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


