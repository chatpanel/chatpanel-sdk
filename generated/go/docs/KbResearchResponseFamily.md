# KbResearchResponseFamily

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Title** | **string** | The tables&#39; title line; empty for a family of columns. | 
**Columns** | Pointer to **string** | The column headings after the first, lower-cased, for a family with no title. | [optional] 
**Doc** | **string** |  | 
**K** | Pointer to **string** | The view key for links into the document, when this gateway signs them. | [optional] 
**Tables** | **int32** | How many tables of the family were read. | 
**RowsOnly** | **bool** | Only the rows the question names are given (false: every table whole). | 
**Groups** | [**[]KbResearchResponseFamilyGroupsInner**](KbResearchResponseFamilyGroupsInner.md) |  | 

## Methods

### NewKbResearchResponseFamily

`func NewKbResearchResponseFamily(title string, doc string, tables int32, rowsOnly bool, groups []KbResearchResponseFamilyGroupsInner, ) *KbResearchResponseFamily`

NewKbResearchResponseFamily instantiates a new KbResearchResponseFamily object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbResearchResponseFamilyWithDefaults

`func NewKbResearchResponseFamilyWithDefaults() *KbResearchResponseFamily`

NewKbResearchResponseFamilyWithDefaults instantiates a new KbResearchResponseFamily object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTitle

`func (o *KbResearchResponseFamily) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbResearchResponseFamily) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbResearchResponseFamily) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetColumns

`func (o *KbResearchResponseFamily) GetColumns() string`

GetColumns returns the Columns field if non-nil, zero value otherwise.

### GetColumnsOk

`func (o *KbResearchResponseFamily) GetColumnsOk() (*string, bool)`

GetColumnsOk returns a tuple with the Columns field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetColumns

`func (o *KbResearchResponseFamily) SetColumns(v string)`

SetColumns sets Columns field to given value.

### HasColumns

`func (o *KbResearchResponseFamily) HasColumns() bool`

HasColumns returns a boolean if a field has been set.

### GetDoc

`func (o *KbResearchResponseFamily) GetDoc() string`

GetDoc returns the Doc field if non-nil, zero value otherwise.

### GetDocOk

`func (o *KbResearchResponseFamily) GetDocOk() (*string, bool)`

GetDocOk returns a tuple with the Doc field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoc

`func (o *KbResearchResponseFamily) SetDoc(v string)`

SetDoc sets Doc field to given value.


### GetK

`func (o *KbResearchResponseFamily) GetK() string`

GetK returns the K field if non-nil, zero value otherwise.

### GetKOk

`func (o *KbResearchResponseFamily) GetKOk() (*string, bool)`

GetKOk returns a tuple with the K field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetK

`func (o *KbResearchResponseFamily) SetK(v string)`

SetK sets K field to given value.

### HasK

`func (o *KbResearchResponseFamily) HasK() bool`

HasK returns a boolean if a field has been set.

### GetTables

`func (o *KbResearchResponseFamily) GetTables() int32`

GetTables returns the Tables field if non-nil, zero value otherwise.

### GetTablesOk

`func (o *KbResearchResponseFamily) GetTablesOk() (*int32, bool)`

GetTablesOk returns a tuple with the Tables field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTables

`func (o *KbResearchResponseFamily) SetTables(v int32)`

SetTables sets Tables field to given value.


### GetRowsOnly

`func (o *KbResearchResponseFamily) GetRowsOnly() bool`

GetRowsOnly returns the RowsOnly field if non-nil, zero value otherwise.

### GetRowsOnlyOk

`func (o *KbResearchResponseFamily) GetRowsOnlyOk() (*bool, bool)`

GetRowsOnlyOk returns a tuple with the RowsOnly field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRowsOnly

`func (o *KbResearchResponseFamily) SetRowsOnly(v bool)`

SetRowsOnly sets RowsOnly field to given value.


### GetGroups

`func (o *KbResearchResponseFamily) GetGroups() []KbResearchResponseFamilyGroupsInner`

GetGroups returns the Groups field if non-nil, zero value otherwise.

### GetGroupsOk

`func (o *KbResearchResponseFamily) GetGroupsOk() (*[]KbResearchResponseFamilyGroupsInner, bool)`

GetGroupsOk returns a tuple with the Groups field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGroups

`func (o *KbResearchResponseFamily) SetGroups(v []KbResearchResponseFamilyGroupsInner)`

SetGroups sets Groups field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


