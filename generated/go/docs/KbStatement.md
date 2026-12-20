# KbStatement

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Text** | Pointer to **string** |  | [optional] 
**Before** | Pointer to **string** |  | [optional] 
**After** | Pointer to **string** |  | [optional] 
**Page** | Pointer to **int32** |  | [optional] 
**PageBefore** | Pointer to **int32** |  | [optional] 
**Section** | Pointer to **string** |  | [optional] 
**Chunk** | Pointer to **string** |  | [optional] 
**Numbers** | Pointer to [**KbStatementNumbers**](KbStatementNumbers.md) |  | [optional] 

## Methods

### NewKbStatement

`func NewKbStatement() *KbStatement`

NewKbStatement instantiates a new KbStatement object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbStatementWithDefaults

`func NewKbStatementWithDefaults() *KbStatement`

NewKbStatementWithDefaults instantiates a new KbStatement object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetText

`func (o *KbStatement) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *KbStatement) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *KbStatement) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *KbStatement) HasText() bool`

HasText returns a boolean if a field has been set.

### GetBefore

`func (o *KbStatement) GetBefore() string`

GetBefore returns the Before field if non-nil, zero value otherwise.

### GetBeforeOk

`func (o *KbStatement) GetBeforeOk() (*string, bool)`

GetBeforeOk returns a tuple with the Before field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBefore

`func (o *KbStatement) SetBefore(v string)`

SetBefore sets Before field to given value.

### HasBefore

`func (o *KbStatement) HasBefore() bool`

HasBefore returns a boolean if a field has been set.

### GetAfter

`func (o *KbStatement) GetAfter() string`

GetAfter returns the After field if non-nil, zero value otherwise.

### GetAfterOk

`func (o *KbStatement) GetAfterOk() (*string, bool)`

GetAfterOk returns a tuple with the After field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAfter

`func (o *KbStatement) SetAfter(v string)`

SetAfter sets After field to given value.

### HasAfter

`func (o *KbStatement) HasAfter() bool`

HasAfter returns a boolean if a field has been set.

### GetPage

`func (o *KbStatement) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbStatement) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbStatement) SetPage(v int32)`

SetPage sets Page field to given value.

### HasPage

`func (o *KbStatement) HasPage() bool`

HasPage returns a boolean if a field has been set.

### GetPageBefore

`func (o *KbStatement) GetPageBefore() int32`

GetPageBefore returns the PageBefore field if non-nil, zero value otherwise.

### GetPageBeforeOk

`func (o *KbStatement) GetPageBeforeOk() (*int32, bool)`

GetPageBeforeOk returns a tuple with the PageBefore field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPageBefore

`func (o *KbStatement) SetPageBefore(v int32)`

SetPageBefore sets PageBefore field to given value.

### HasPageBefore

`func (o *KbStatement) HasPageBefore() bool`

HasPageBefore returns a boolean if a field has been set.

### GetSection

`func (o *KbStatement) GetSection() string`

GetSection returns the Section field if non-nil, zero value otherwise.

### GetSectionOk

`func (o *KbStatement) GetSectionOk() (*string, bool)`

GetSectionOk returns a tuple with the Section field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSection

`func (o *KbStatement) SetSection(v string)`

SetSection sets Section field to given value.

### HasSection

`func (o *KbStatement) HasSection() bool`

HasSection returns a boolean if a field has been set.

### GetChunk

`func (o *KbStatement) GetChunk() string`

GetChunk returns the Chunk field if non-nil, zero value otherwise.

### GetChunkOk

`func (o *KbStatement) GetChunkOk() (*string, bool)`

GetChunkOk returns a tuple with the Chunk field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChunk

`func (o *KbStatement) SetChunk(v string)`

SetChunk sets Chunk field to given value.

### HasChunk

`func (o *KbStatement) HasChunk() bool`

HasChunk returns a boolean if a field has been set.

### GetNumbers

`func (o *KbStatement) GetNumbers() KbStatementNumbers`

GetNumbers returns the Numbers field if non-nil, zero value otherwise.

### GetNumbersOk

`func (o *KbStatement) GetNumbersOk() (*KbStatementNumbers, bool)`

GetNumbersOk returns a tuple with the Numbers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNumbers

`func (o *KbStatement) SetNumbers(v KbStatementNumbers)`

SetNumbers sets Numbers field to given value.

### HasNumbers

`func (o *KbStatement) HasNumbers() bool`

HasNumbers returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


