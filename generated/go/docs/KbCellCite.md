# KbCellCite

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | Pointer to **string** |  | [optional] 
**Caption** | **string** |  | 
**How** | **string** | As on the table (KbTable). | 
**Sure** | **bool** |  | 
**Why** | Pointer to **[]string** |  | [optional] 
**Page** | Pointer to **int32** |  | [optional] 
**Box** | Pointer to **[]float32** |  | [optional] 
**Of** | Pointer to **[]float32** |  | [optional] 
**Part** | Pointer to **[]int32** |  | [optional] 
**Cell** | Pointer to [**KbTableCell**](KbTableCell.md) |  | [optional] 
**Row** | **[]string** | The headings of its row, from the outermost in. | 
**Column** | **[]string** |  | 
**Notes** | [**[]KbTableNote**](KbTableNote.md) |  | 
**True** | Pointer to **[]map[string]interface{}** | When a note states the value: the cells that carry the note. | [optional] 

## Methods

### NewKbCellCite

`func NewKbCellCite(caption string, how string, sure bool, row []string, column []string, notes []KbTableNote, ) *KbCellCite`

NewKbCellCite instantiates a new KbCellCite object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbCellCiteWithDefaults

`func NewKbCellCiteWithDefaults() *KbCellCite`

NewKbCellCiteWithDefaults instantiates a new KbCellCite object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbCellCite) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbCellCite) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbCellCite) SetId(v string)`

SetId sets Id field to given value.

### HasId

`func (o *KbCellCite) HasId() bool`

HasId returns a boolean if a field has been set.

### GetCaption

`func (o *KbCellCite) GetCaption() string`

GetCaption returns the Caption field if non-nil, zero value otherwise.

### GetCaptionOk

`func (o *KbCellCite) GetCaptionOk() (*string, bool)`

GetCaptionOk returns a tuple with the Caption field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCaption

`func (o *KbCellCite) SetCaption(v string)`

SetCaption sets Caption field to given value.


### GetHow

`func (o *KbCellCite) GetHow() string`

GetHow returns the How field if non-nil, zero value otherwise.

### GetHowOk

`func (o *KbCellCite) GetHowOk() (*string, bool)`

GetHowOk returns a tuple with the How field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHow

`func (o *KbCellCite) SetHow(v string)`

SetHow sets How field to given value.


### GetSure

`func (o *KbCellCite) GetSure() bool`

GetSure returns the Sure field if non-nil, zero value otherwise.

### GetSureOk

`func (o *KbCellCite) GetSureOk() (*bool, bool)`

GetSureOk returns a tuple with the Sure field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSure

`func (o *KbCellCite) SetSure(v bool)`

SetSure sets Sure field to given value.


### GetWhy

`func (o *KbCellCite) GetWhy() []string`

GetWhy returns the Why field if non-nil, zero value otherwise.

### GetWhyOk

`func (o *KbCellCite) GetWhyOk() (*[]string, bool)`

GetWhyOk returns a tuple with the Why field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhy

`func (o *KbCellCite) SetWhy(v []string)`

SetWhy sets Why field to given value.

### HasWhy

`func (o *KbCellCite) HasWhy() bool`

HasWhy returns a boolean if a field has been set.

### GetPage

`func (o *KbCellCite) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbCellCite) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbCellCite) SetPage(v int32)`

SetPage sets Page field to given value.

### HasPage

`func (o *KbCellCite) HasPage() bool`

HasPage returns a boolean if a field has been set.

### GetBox

`func (o *KbCellCite) GetBox() []float32`

GetBox returns the Box field if non-nil, zero value otherwise.

### GetBoxOk

`func (o *KbCellCite) GetBoxOk() (*[]float32, bool)`

GetBoxOk returns a tuple with the Box field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBox

`func (o *KbCellCite) SetBox(v []float32)`

SetBox sets Box field to given value.

### HasBox

`func (o *KbCellCite) HasBox() bool`

HasBox returns a boolean if a field has been set.

### GetOf

`func (o *KbCellCite) GetOf() []float32`

GetOf returns the Of field if non-nil, zero value otherwise.

### GetOfOk

`func (o *KbCellCite) GetOfOk() (*[]float32, bool)`

GetOfOk returns a tuple with the Of field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOf

`func (o *KbCellCite) SetOf(v []float32)`

SetOf sets Of field to given value.

### HasOf

`func (o *KbCellCite) HasOf() bool`

HasOf returns a boolean if a field has been set.

### GetPart

`func (o *KbCellCite) GetPart() []int32`

GetPart returns the Part field if non-nil, zero value otherwise.

### GetPartOk

`func (o *KbCellCite) GetPartOk() (*[]int32, bool)`

GetPartOk returns a tuple with the Part field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPart

`func (o *KbCellCite) SetPart(v []int32)`

SetPart sets Part field to given value.

### HasPart

`func (o *KbCellCite) HasPart() bool`

HasPart returns a boolean if a field has been set.

### GetCell

`func (o *KbCellCite) GetCell() KbTableCell`

GetCell returns the Cell field if non-nil, zero value otherwise.

### GetCellOk

`func (o *KbCellCite) GetCellOk() (*KbTableCell, bool)`

GetCellOk returns a tuple with the Cell field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCell

`func (o *KbCellCite) SetCell(v KbTableCell)`

SetCell sets Cell field to given value.

### HasCell

`func (o *KbCellCite) HasCell() bool`

HasCell returns a boolean if a field has been set.

### GetRow

`func (o *KbCellCite) GetRow() []string`

GetRow returns the Row field if non-nil, zero value otherwise.

### GetRowOk

`func (o *KbCellCite) GetRowOk() (*[]string, bool)`

GetRowOk returns a tuple with the Row field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRow

`func (o *KbCellCite) SetRow(v []string)`

SetRow sets Row field to given value.


### GetColumn

`func (o *KbCellCite) GetColumn() []string`

GetColumn returns the Column field if non-nil, zero value otherwise.

### GetColumnOk

`func (o *KbCellCite) GetColumnOk() (*[]string, bool)`

GetColumnOk returns a tuple with the Column field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetColumn

`func (o *KbCellCite) SetColumn(v []string)`

SetColumn sets Column field to given value.


### GetNotes

`func (o *KbCellCite) GetNotes() []KbTableNote`

GetNotes returns the Notes field if non-nil, zero value otherwise.

### GetNotesOk

`func (o *KbCellCite) GetNotesOk() (*[]KbTableNote, bool)`

GetNotesOk returns a tuple with the Notes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNotes

`func (o *KbCellCite) SetNotes(v []KbTableNote)`

SetNotes sets Notes field to given value.


### GetTrue

`func (o *KbCellCite) GetTrue() []map[string]interface{}`

GetTrue returns the True field if non-nil, zero value otherwise.

### GetTrueOk

`func (o *KbCellCite) GetTrueOk() (*[]map[string]interface{}, bool)`

GetTrueOk returns a tuple with the True field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTrue

`func (o *KbCellCite) SetTrue(v []map[string]interface{})`

SetTrue sets True field to given value.

### HasTrue

`func (o *KbCellCite) HasTrue() bool`

HasTrue returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


