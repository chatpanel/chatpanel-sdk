# KbInstructions

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Text** | **string** |  | 
**Personal** | **string** | &#x60;off&#x60;: a person&#39;s own instructions are not sent with this base. | 
**At** | Pointer to **int64** | When they were last set (ms since the epoch). | [optional] 

## Methods

### NewKbInstructions

`func NewKbInstructions(text string, personal string, ) *KbInstructions`

NewKbInstructions instantiates a new KbInstructions object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbInstructionsWithDefaults

`func NewKbInstructionsWithDefaults() *KbInstructions`

NewKbInstructionsWithDefaults instantiates a new KbInstructions object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetText

`func (o *KbInstructions) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *KbInstructions) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *KbInstructions) SetText(v string)`

SetText sets Text field to given value.


### GetPersonal

`func (o *KbInstructions) GetPersonal() string`

GetPersonal returns the Personal field if non-nil, zero value otherwise.

### GetPersonalOk

`func (o *KbInstructions) GetPersonalOk() (*string, bool)`

GetPersonalOk returns a tuple with the Personal field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPersonal

`func (o *KbInstructions) SetPersonal(v string)`

SetPersonal sets Personal field to given value.


### GetAt

`func (o *KbInstructions) GetAt() int64`

GetAt returns the At field if non-nil, zero value otherwise.

### GetAtOk

`func (o *KbInstructions) GetAtOk() (*int64, bool)`

GetAtOk returns a tuple with the At field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAt

`func (o *KbInstructions) SetAt(v int64)`

SetAt sets At field to given value.

### HasAt

`func (o *KbInstructions) HasAt() bool`

HasAt returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


