# KbTableCell

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**R** | **int32** |  | 
**C** | **int32** |  | 
**Rs** | Pointer to **int32** | Rows it covers, when more than one. | [optional] 
**Cs** | Pointer to **int32** | Columns it covers, when more than one. | [optional] 
**Text** | **string** |  | 
**In** | Pointer to **float32** | How far a label is set in: what is under what. | [optional] 
**Box** | Pointer to **[]float32** |  | [optional] 

## Methods

### NewKbTableCell

`func NewKbTableCell(r int32, c int32, text string, ) *KbTableCell`

NewKbTableCell instantiates a new KbTableCell object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbTableCellWithDefaults

`func NewKbTableCellWithDefaults() *KbTableCell`

NewKbTableCellWithDefaults instantiates a new KbTableCell object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetR

`func (o *KbTableCell) GetR() int32`

GetR returns the R field if non-nil, zero value otherwise.

### GetROk

`func (o *KbTableCell) GetROk() (*int32, bool)`

GetROk returns a tuple with the R field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetR

`func (o *KbTableCell) SetR(v int32)`

SetR sets R field to given value.


### GetC

`func (o *KbTableCell) GetC() int32`

GetC returns the C field if non-nil, zero value otherwise.

### GetCOk

`func (o *KbTableCell) GetCOk() (*int32, bool)`

GetCOk returns a tuple with the C field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetC

`func (o *KbTableCell) SetC(v int32)`

SetC sets C field to given value.


### GetRs

`func (o *KbTableCell) GetRs() int32`

GetRs returns the Rs field if non-nil, zero value otherwise.

### GetRsOk

`func (o *KbTableCell) GetRsOk() (*int32, bool)`

GetRsOk returns a tuple with the Rs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRs

`func (o *KbTableCell) SetRs(v int32)`

SetRs sets Rs field to given value.

### HasRs

`func (o *KbTableCell) HasRs() bool`

HasRs returns a boolean if a field has been set.

### GetCs

`func (o *KbTableCell) GetCs() int32`

GetCs returns the Cs field if non-nil, zero value otherwise.

### GetCsOk

`func (o *KbTableCell) GetCsOk() (*int32, bool)`

GetCsOk returns a tuple with the Cs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCs

`func (o *KbTableCell) SetCs(v int32)`

SetCs sets Cs field to given value.

### HasCs

`func (o *KbTableCell) HasCs() bool`

HasCs returns a boolean if a field has been set.

### GetText

`func (o *KbTableCell) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *KbTableCell) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *KbTableCell) SetText(v string)`

SetText sets Text field to given value.


### GetIn

`func (o *KbTableCell) GetIn() float32`

GetIn returns the In field if non-nil, zero value otherwise.

### GetInOk

`func (o *KbTableCell) GetInOk() (*float32, bool)`

GetInOk returns a tuple with the In field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIn

`func (o *KbTableCell) SetIn(v float32)`

SetIn sets In field to given value.

### HasIn

`func (o *KbTableCell) HasIn() bool`

HasIn returns a boolean if a field has been set.

### GetBox

`func (o *KbTableCell) GetBox() []float32`

GetBox returns the Box field if non-nil, zero value otherwise.

### GetBoxOk

`func (o *KbTableCell) GetBoxOk() (*[]float32, bool)`

GetBoxOk returns a tuple with the Box field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBox

`func (o *KbTableCell) SetBox(v []float32)`

SetBox sets Box field to given value.

### HasBox

`func (o *KbTableCell) HasBox() bool`

HasBox returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


