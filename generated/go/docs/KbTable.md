# KbTable

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | Pointer to **string** | &#x60;p2862.1&#x60;: its page, and its place there. | [optional] 
**Page** | Pointer to **int32** |  | [optional] 
**Caption** | Pointer to **string** |  | [optional] 
**Rows** | **int32** |  | 
**Cols** | **int32** |  | 
**Head** | **int32** | How many of its first rows are headings. | 
**Cells** | [**[]KbTableCell**](KbTableCell.md) |  | 
**Notes** | Pointer to [**[]KbTableNote**](KbTableNote.md) |  | [optional] 
**How** | **string** | What its cells were known by: &#x60;ruled&#x60; drawn lines, &#x60;across&#x60; lines drawn only under its rows, &#x60;spaced&#x60; or &#x60;spacing&#x60; words lined up with white between them, &#x60;markup&#x60; the file&#39;s own, &#x60;seen&#x60; its layout from a model on this machine that was shown the page, every figure of it found in the page&#39;s own print. More may come. | 
**Sure** | **bool** | The reading was checked and held. | 
**Why** | Pointer to **[]string** | What did not hold, when it is not sure. | [optional] 
**Box** | Pointer to **[]float32** | Where it stands on the page: left, bottom, right, top, in the page&#39;s points (a PDF). | [optional] 
**Of** | Pointer to **[]float32** | The size of that page. | [optional] 
**Part** | Pointer to **[]int32** | &#x60;[2, 3]&#x60;: the second of three pages it goes over. | [optional] 
**First** | Pointer to **string** | The id of its first part. | [optional] 

## Methods

### NewKbTable

`func NewKbTable(rows int32, cols int32, head int32, cells []KbTableCell, how string, sure bool, ) *KbTable`

NewKbTable instantiates a new KbTable object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbTableWithDefaults

`func NewKbTableWithDefaults() *KbTable`

NewKbTableWithDefaults instantiates a new KbTable object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbTable) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbTable) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbTable) SetId(v string)`

SetId sets Id field to given value.

### HasId

`func (o *KbTable) HasId() bool`

HasId returns a boolean if a field has been set.

### GetPage

`func (o *KbTable) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbTable) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbTable) SetPage(v int32)`

SetPage sets Page field to given value.

### HasPage

`func (o *KbTable) HasPage() bool`

HasPage returns a boolean if a field has been set.

### GetCaption

`func (o *KbTable) GetCaption() string`

GetCaption returns the Caption field if non-nil, zero value otherwise.

### GetCaptionOk

`func (o *KbTable) GetCaptionOk() (*string, bool)`

GetCaptionOk returns a tuple with the Caption field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCaption

`func (o *KbTable) SetCaption(v string)`

SetCaption sets Caption field to given value.

### HasCaption

`func (o *KbTable) HasCaption() bool`

HasCaption returns a boolean if a field has been set.

### GetRows

`func (o *KbTable) GetRows() int32`

GetRows returns the Rows field if non-nil, zero value otherwise.

### GetRowsOk

`func (o *KbTable) GetRowsOk() (*int32, bool)`

GetRowsOk returns a tuple with the Rows field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRows

`func (o *KbTable) SetRows(v int32)`

SetRows sets Rows field to given value.


### GetCols

`func (o *KbTable) GetCols() int32`

GetCols returns the Cols field if non-nil, zero value otherwise.

### GetColsOk

`func (o *KbTable) GetColsOk() (*int32, bool)`

GetColsOk returns a tuple with the Cols field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCols

`func (o *KbTable) SetCols(v int32)`

SetCols sets Cols field to given value.


### GetHead

`func (o *KbTable) GetHead() int32`

GetHead returns the Head field if non-nil, zero value otherwise.

### GetHeadOk

`func (o *KbTable) GetHeadOk() (*int32, bool)`

GetHeadOk returns a tuple with the Head field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHead

`func (o *KbTable) SetHead(v int32)`

SetHead sets Head field to given value.


### GetCells

`func (o *KbTable) GetCells() []KbTableCell`

GetCells returns the Cells field if non-nil, zero value otherwise.

### GetCellsOk

`func (o *KbTable) GetCellsOk() (*[]KbTableCell, bool)`

GetCellsOk returns a tuple with the Cells field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCells

`func (o *KbTable) SetCells(v []KbTableCell)`

SetCells sets Cells field to given value.


### GetNotes

`func (o *KbTable) GetNotes() []KbTableNote`

GetNotes returns the Notes field if non-nil, zero value otherwise.

### GetNotesOk

`func (o *KbTable) GetNotesOk() (*[]KbTableNote, bool)`

GetNotesOk returns a tuple with the Notes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNotes

`func (o *KbTable) SetNotes(v []KbTableNote)`

SetNotes sets Notes field to given value.

### HasNotes

`func (o *KbTable) HasNotes() bool`

HasNotes returns a boolean if a field has been set.

### GetHow

`func (o *KbTable) GetHow() string`

GetHow returns the How field if non-nil, zero value otherwise.

### GetHowOk

`func (o *KbTable) GetHowOk() (*string, bool)`

GetHowOk returns a tuple with the How field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHow

`func (o *KbTable) SetHow(v string)`

SetHow sets How field to given value.


### GetSure

`func (o *KbTable) GetSure() bool`

GetSure returns the Sure field if non-nil, zero value otherwise.

### GetSureOk

`func (o *KbTable) GetSureOk() (*bool, bool)`

GetSureOk returns a tuple with the Sure field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSure

`func (o *KbTable) SetSure(v bool)`

SetSure sets Sure field to given value.


### GetWhy

`func (o *KbTable) GetWhy() []string`

GetWhy returns the Why field if non-nil, zero value otherwise.

### GetWhyOk

`func (o *KbTable) GetWhyOk() (*[]string, bool)`

GetWhyOk returns a tuple with the Why field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhy

`func (o *KbTable) SetWhy(v []string)`

SetWhy sets Why field to given value.

### HasWhy

`func (o *KbTable) HasWhy() bool`

HasWhy returns a boolean if a field has been set.

### GetBox

`func (o *KbTable) GetBox() []float32`

GetBox returns the Box field if non-nil, zero value otherwise.

### GetBoxOk

`func (o *KbTable) GetBoxOk() (*[]float32, bool)`

GetBoxOk returns a tuple with the Box field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBox

`func (o *KbTable) SetBox(v []float32)`

SetBox sets Box field to given value.

### HasBox

`func (o *KbTable) HasBox() bool`

HasBox returns a boolean if a field has been set.

### GetOf

`func (o *KbTable) GetOf() []float32`

GetOf returns the Of field if non-nil, zero value otherwise.

### GetOfOk

`func (o *KbTable) GetOfOk() (*[]float32, bool)`

GetOfOk returns a tuple with the Of field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOf

`func (o *KbTable) SetOf(v []float32)`

SetOf sets Of field to given value.

### HasOf

`func (o *KbTable) HasOf() bool`

HasOf returns a boolean if a field has been set.

### GetPart

`func (o *KbTable) GetPart() []int32`

GetPart returns the Part field if non-nil, zero value otherwise.

### GetPartOk

`func (o *KbTable) GetPartOk() (*[]int32, bool)`

GetPartOk returns a tuple with the Part field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPart

`func (o *KbTable) SetPart(v []int32)`

SetPart sets Part field to given value.

### HasPart

`func (o *KbTable) HasPart() bool`

HasPart returns a boolean if a field has been set.

### GetFirst

`func (o *KbTable) GetFirst() string`

GetFirst returns the First field if non-nil, zero value otherwise.

### GetFirstOk

`func (o *KbTable) GetFirstOk() (*string, bool)`

GetFirstOk returns a tuple with the First field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFirst

`func (o *KbTable) SetFirst(v string)`

SetFirst sets First field to given value.

### HasFirst

`func (o *KbTable) HasFirst() bool`

HasFirst returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


