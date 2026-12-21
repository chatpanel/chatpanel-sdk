# DictationEditRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Utterance** | **string** | One finished utterance from speech-to-text, as heard (up to 2,000 characters). | 
**Text** | Pointer to **string** | What this dictation wrote so far; only its last 4,000 characters are read. | [optional] 
**Session** | Pointer to **string** | The speech session the utterance was heard on. When that session is kept (opened with &#x60;keep: true&#x60;), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept. | [optional] 
**Capture** | Pointer to **string** | Where the utterance was said, for the kept record&#39;s typed text (events dictation-edit.js). Absent: dictation. | [optional] 

## Methods

### NewDictationEditRequest

`func NewDictationEditRequest(utterance string, ) *DictationEditRequest`

NewDictationEditRequest instantiates a new DictationEditRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDictationEditRequestWithDefaults

`func NewDictationEditRequestWithDefaults() *DictationEditRequest`

NewDictationEditRequestWithDefaults instantiates a new DictationEditRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetUtterance

`func (o *DictationEditRequest) GetUtterance() string`

GetUtterance returns the Utterance field if non-nil, zero value otherwise.

### GetUtteranceOk

`func (o *DictationEditRequest) GetUtteranceOk() (*string, bool)`

GetUtteranceOk returns a tuple with the Utterance field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUtterance

`func (o *DictationEditRequest) SetUtterance(v string)`

SetUtterance sets Utterance field to given value.


### GetText

`func (o *DictationEditRequest) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *DictationEditRequest) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *DictationEditRequest) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *DictationEditRequest) HasText() bool`

HasText returns a boolean if a field has been set.

### GetSession

`func (o *DictationEditRequest) GetSession() string`

GetSession returns the Session field if non-nil, zero value otherwise.

### GetSessionOk

`func (o *DictationEditRequest) GetSessionOk() (*string, bool)`

GetSessionOk returns a tuple with the Session field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSession

`func (o *DictationEditRequest) SetSession(v string)`

SetSession sets Session field to given value.

### HasSession

`func (o *DictationEditRequest) HasSession() bool`

HasSession returns a boolean if a field has been set.

### GetCapture

`func (o *DictationEditRequest) GetCapture() string`

GetCapture returns the Capture field if non-nil, zero value otherwise.

### GetCaptureOk

`func (o *DictationEditRequest) GetCaptureOk() (*string, bool)`

GetCaptureOk returns a tuple with the Capture field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCapture

`func (o *DictationEditRequest) SetCapture(v string)`

SetCapture sets Capture field to given value.

### HasCapture

`func (o *DictationEditRequest) HasCapture() bool`

HasCapture returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


