# DictationEditDecision

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** |  | 
**Scope** | Pointer to **string** | scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode. | [optional] 
**Text** | Pointer to **string** | replace: the new words, as the utterance spells them. | [optional] 
**Find** | Pointer to **string** | change: the written words to swap. | [optional] 
**To** | Pointer to **string** | change: what they become. | [optional] 
**Speaker** | Pointer to **string** | rename_speaker: the label, e.g. &#39;Speaker 3&#39;. | [optional] 
**Name** | Pointer to **string** | rename_speaker: who that speaker is. | [optional] 
**Language** | Pointer to **string** | language: an ISO 639-1 code. | [optional] 

## Methods

### NewDictationEditDecision

`func NewDictationEditDecision(kind string, ) *DictationEditDecision`

NewDictationEditDecision instantiates a new DictationEditDecision object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDictationEditDecisionWithDefaults

`func NewDictationEditDecisionWithDefaults() *DictationEditDecision`

NewDictationEditDecisionWithDefaults instantiates a new DictationEditDecision object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *DictationEditDecision) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *DictationEditDecision) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *DictationEditDecision) SetKind(v string)`

SetKind sets Kind field to given value.


### GetScope

`func (o *DictationEditDecision) GetScope() string`

GetScope returns the Scope field if non-nil, zero value otherwise.

### GetScopeOk

`func (o *DictationEditDecision) GetScopeOk() (*string, bool)`

GetScopeOk returns a tuple with the Scope field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScope

`func (o *DictationEditDecision) SetScope(v string)`

SetScope sets Scope field to given value.

### HasScope

`func (o *DictationEditDecision) HasScope() bool`

HasScope returns a boolean if a field has been set.

### GetText

`func (o *DictationEditDecision) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *DictationEditDecision) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *DictationEditDecision) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *DictationEditDecision) HasText() bool`

HasText returns a boolean if a field has been set.

### GetFind

`func (o *DictationEditDecision) GetFind() string`

GetFind returns the Find field if non-nil, zero value otherwise.

### GetFindOk

`func (o *DictationEditDecision) GetFindOk() (*string, bool)`

GetFindOk returns a tuple with the Find field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFind

`func (o *DictationEditDecision) SetFind(v string)`

SetFind sets Find field to given value.

### HasFind

`func (o *DictationEditDecision) HasFind() bool`

HasFind returns a boolean if a field has been set.

### GetTo

`func (o *DictationEditDecision) GetTo() string`

GetTo returns the To field if non-nil, zero value otherwise.

### GetToOk

`func (o *DictationEditDecision) GetToOk() (*string, bool)`

GetToOk returns a tuple with the To field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTo

`func (o *DictationEditDecision) SetTo(v string)`

SetTo sets To field to given value.

### HasTo

`func (o *DictationEditDecision) HasTo() bool`

HasTo returns a boolean if a field has been set.

### GetSpeaker

`func (o *DictationEditDecision) GetSpeaker() string`

GetSpeaker returns the Speaker field if non-nil, zero value otherwise.

### GetSpeakerOk

`func (o *DictationEditDecision) GetSpeakerOk() (*string, bool)`

GetSpeakerOk returns a tuple with the Speaker field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSpeaker

`func (o *DictationEditDecision) SetSpeaker(v string)`

SetSpeaker sets Speaker field to given value.

### HasSpeaker

`func (o *DictationEditDecision) HasSpeaker() bool`

HasSpeaker returns a boolean if a field has been set.

### GetName

`func (o *DictationEditDecision) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *DictationEditDecision) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *DictationEditDecision) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *DictationEditDecision) HasName() bool`

HasName returns a boolean if a field has been set.

### GetLanguage

`func (o *DictationEditDecision) GetLanguage() string`

GetLanguage returns the Language field if non-nil, zero value otherwise.

### GetLanguageOk

`func (o *DictationEditDecision) GetLanguageOk() (*string, bool)`

GetLanguageOk returns a tuple with the Language field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLanguage

`func (o *DictationEditDecision) SetLanguage(v string)`

SetLanguage sets Language field to given value.

### HasLanguage

`func (o *DictationEditDecision) HasLanguage() bool`

HasLanguage returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


