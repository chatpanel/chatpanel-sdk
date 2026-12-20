# KbTableNote

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Mark** | Pointer to **string** |  | [optional] 
**Text** | **string** |  | 
**True** | Pointer to **string** | In a citation: what the mark stands on - the &#x60;value&#x60;, its &#x60;row&#x60;, its &#x60;column&#x60; or the &#x60;caption&#x60;. | [optional] 
**States** | Pointer to **bool** | In a citation: the value is stated by this note, not by a cell. | [optional] 
**Page** | Pointer to **int32** |  | [optional] 
**Box** | Pointer to **[]float32** |  | [optional] 

## Methods

### NewKbTableNote

`func NewKbTableNote(text string, ) *KbTableNote`

NewKbTableNote instantiates a new KbTableNote object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbTableNoteWithDefaults

`func NewKbTableNoteWithDefaults() *KbTableNote`

NewKbTableNoteWithDefaults instantiates a new KbTableNote object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetMark

`func (o *KbTableNote) GetMark() string`

GetMark returns the Mark field if non-nil, zero value otherwise.

### GetMarkOk

`func (o *KbTableNote) GetMarkOk() (*string, bool)`

GetMarkOk returns a tuple with the Mark field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMark

`func (o *KbTableNote) SetMark(v string)`

SetMark sets Mark field to given value.

### HasMark

`func (o *KbTableNote) HasMark() bool`

HasMark returns a boolean if a field has been set.

### GetText

`func (o *KbTableNote) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *KbTableNote) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *KbTableNote) SetText(v string)`

SetText sets Text field to given value.


### GetTrue

`func (o *KbTableNote) GetTrue() string`

GetTrue returns the True field if non-nil, zero value otherwise.

### GetTrueOk

`func (o *KbTableNote) GetTrueOk() (*string, bool)`

GetTrueOk returns a tuple with the True field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTrue

`func (o *KbTableNote) SetTrue(v string)`

SetTrue sets True field to given value.

### HasTrue

`func (o *KbTableNote) HasTrue() bool`

HasTrue returns a boolean if a field has been set.

### GetStates

`func (o *KbTableNote) GetStates() bool`

GetStates returns the States field if non-nil, zero value otherwise.

### GetStatesOk

`func (o *KbTableNote) GetStatesOk() (*bool, bool)`

GetStatesOk returns a tuple with the States field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStates

`func (o *KbTableNote) SetStates(v bool)`

SetStates sets States field to given value.

### HasStates

`func (o *KbTableNote) HasStates() bool`

HasStates returns a boolean if a field has been set.

### GetPage

`func (o *KbTableNote) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbTableNote) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbTableNote) SetPage(v int32)`

SetPage sets Page field to given value.

### HasPage

`func (o *KbTableNote) HasPage() bool`

HasPage returns a boolean if a field has been set.

### GetBox

`func (o *KbTableNote) GetBox() []float32`

GetBox returns the Box field if non-nil, zero value otherwise.

### GetBoxOk

`func (o *KbTableNote) GetBoxOk() (*[]float32, bool)`

GetBoxOk returns a tuple with the Box field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBox

`func (o *KbTableNote) SetBox(v []float32)`

SetBox sets Box field to given value.

### HasBox

`func (o *KbTableNote) HasBox() bool`

HasBox returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


