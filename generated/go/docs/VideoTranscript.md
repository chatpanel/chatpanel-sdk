# VideoTranscript

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Title** | **string** |  | 
**Url** | Pointer to **string** |  | [optional] 
**Path** | Pointer to **string** |  | [optional] 
**Language** | Pointer to **string** |  | [optional] 
**Source** | Pointer to **string** | &#x60;captions&#x60;, or &#x60;speech&#x60;: a speech model&#39;s words, where a name may be misspelt. | [optional] 
**Heard** | Pointer to **bool** | Transcribed from its sound. | [optional] 
**DurationSec** | Pointer to **int32** |  | [optional] 
**Text** | **string** | Markdown: what it is, then &#x60;## Transcript&#x60; with a &#x60;[m:ss]&#x60; moment on each paragraph. | 
**Chars** | Pointer to **int32** |  | [optional] 

## Methods

### NewVideoTranscript

`func NewVideoTranscript(title string, text string, ) *VideoTranscript`

NewVideoTranscript instantiates a new VideoTranscript object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewVideoTranscriptWithDefaults

`func NewVideoTranscriptWithDefaults() *VideoTranscript`

NewVideoTranscriptWithDefaults instantiates a new VideoTranscript object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTitle

`func (o *VideoTranscript) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *VideoTranscript) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *VideoTranscript) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetUrl

`func (o *VideoTranscript) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *VideoTranscript) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *VideoTranscript) SetUrl(v string)`

SetUrl sets Url field to given value.

### HasUrl

`func (o *VideoTranscript) HasUrl() bool`

HasUrl returns a boolean if a field has been set.

### GetPath

`func (o *VideoTranscript) GetPath() string`

GetPath returns the Path field if non-nil, zero value otherwise.

### GetPathOk

`func (o *VideoTranscript) GetPathOk() (*string, bool)`

GetPathOk returns a tuple with the Path field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPath

`func (o *VideoTranscript) SetPath(v string)`

SetPath sets Path field to given value.

### HasPath

`func (o *VideoTranscript) HasPath() bool`

HasPath returns a boolean if a field has been set.

### GetLanguage

`func (o *VideoTranscript) GetLanguage() string`

GetLanguage returns the Language field if non-nil, zero value otherwise.

### GetLanguageOk

`func (o *VideoTranscript) GetLanguageOk() (*string, bool)`

GetLanguageOk returns a tuple with the Language field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLanguage

`func (o *VideoTranscript) SetLanguage(v string)`

SetLanguage sets Language field to given value.

### HasLanguage

`func (o *VideoTranscript) HasLanguage() bool`

HasLanguage returns a boolean if a field has been set.

### GetSource

`func (o *VideoTranscript) GetSource() string`

GetSource returns the Source field if non-nil, zero value otherwise.

### GetSourceOk

`func (o *VideoTranscript) GetSourceOk() (*string, bool)`

GetSourceOk returns a tuple with the Source field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSource

`func (o *VideoTranscript) SetSource(v string)`

SetSource sets Source field to given value.

### HasSource

`func (o *VideoTranscript) HasSource() bool`

HasSource returns a boolean if a field has been set.

### GetHeard

`func (o *VideoTranscript) GetHeard() bool`

GetHeard returns the Heard field if non-nil, zero value otherwise.

### GetHeardOk

`func (o *VideoTranscript) GetHeardOk() (*bool, bool)`

GetHeardOk returns a tuple with the Heard field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHeard

`func (o *VideoTranscript) SetHeard(v bool)`

SetHeard sets Heard field to given value.

### HasHeard

`func (o *VideoTranscript) HasHeard() bool`

HasHeard returns a boolean if a field has been set.

### GetDurationSec

`func (o *VideoTranscript) GetDurationSec() int32`

GetDurationSec returns the DurationSec field if non-nil, zero value otherwise.

### GetDurationSecOk

`func (o *VideoTranscript) GetDurationSecOk() (*int32, bool)`

GetDurationSecOk returns a tuple with the DurationSec field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDurationSec

`func (o *VideoTranscript) SetDurationSec(v int32)`

SetDurationSec sets DurationSec field to given value.

### HasDurationSec

`func (o *VideoTranscript) HasDurationSec() bool`

HasDurationSec returns a boolean if a field has been set.

### GetText

`func (o *VideoTranscript) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *VideoTranscript) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *VideoTranscript) SetText(v string)`

SetText sets Text field to given value.


### GetChars

`func (o *VideoTranscript) GetChars() int32`

GetChars returns the Chars field if non-nil, zero value otherwise.

### GetCharsOk

`func (o *VideoTranscript) GetCharsOk() (*int32, bool)`

GetCharsOk returns a tuple with the Chars field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChars

`func (o *VideoTranscript) SetChars(v int32)`

SetChars sets Chars field to given value.

### HasChars

`func (o *VideoTranscript) HasChars() bool`

HasChars returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


