# KbResearchResponseFamilyGroupsInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The table&#39;s passage id. | 
**Name** | **string** | What names its schedule: its lead-in lines (and, for columns, its own first heading). | 
**Page** | **int32** |  | 
**Section** | Pointer to **string** |  | [optional] 
**Cite** | **string** |  | 
**Head** | Pointer to **string** | The table&#39;s header row. | [optional] 
**Rows** | **[]string** | Its rows, cells joined by &#x60; | &#x60;, in the document&#39;s words. | 
**Also** | [**[]KbResearchResponseFamilyGroupsInnerAlsoInner**](KbResearchResponseFamilyGroupsInnerAlsoInner.md) | The other schedules whose rows are the same. | 

## Methods

### NewKbResearchResponseFamilyGroupsInner

`func NewKbResearchResponseFamilyGroupsInner(id string, name string, page int32, cite string, rows []string, also []KbResearchResponseFamilyGroupsInnerAlsoInner, ) *KbResearchResponseFamilyGroupsInner`

NewKbResearchResponseFamilyGroupsInner instantiates a new KbResearchResponseFamilyGroupsInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbResearchResponseFamilyGroupsInnerWithDefaults

`func NewKbResearchResponseFamilyGroupsInnerWithDefaults() *KbResearchResponseFamilyGroupsInner`

NewKbResearchResponseFamilyGroupsInnerWithDefaults instantiates a new KbResearchResponseFamilyGroupsInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbResearchResponseFamilyGroupsInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbResearchResponseFamilyGroupsInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbResearchResponseFamilyGroupsInner) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *KbResearchResponseFamilyGroupsInner) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *KbResearchResponseFamilyGroupsInner) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *KbResearchResponseFamilyGroupsInner) SetName(v string)`

SetName sets Name field to given value.


### GetPage

`func (o *KbResearchResponseFamilyGroupsInner) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbResearchResponseFamilyGroupsInner) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbResearchResponseFamilyGroupsInner) SetPage(v int32)`

SetPage sets Page field to given value.


### GetSection

`func (o *KbResearchResponseFamilyGroupsInner) GetSection() string`

GetSection returns the Section field if non-nil, zero value otherwise.

### GetSectionOk

`func (o *KbResearchResponseFamilyGroupsInner) GetSectionOk() (*string, bool)`

GetSectionOk returns a tuple with the Section field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSection

`func (o *KbResearchResponseFamilyGroupsInner) SetSection(v string)`

SetSection sets Section field to given value.

### HasSection

`func (o *KbResearchResponseFamilyGroupsInner) HasSection() bool`

HasSection returns a boolean if a field has been set.

### GetCite

`func (o *KbResearchResponseFamilyGroupsInner) GetCite() string`

GetCite returns the Cite field if non-nil, zero value otherwise.

### GetCiteOk

`func (o *KbResearchResponseFamilyGroupsInner) GetCiteOk() (*string, bool)`

GetCiteOk returns a tuple with the Cite field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCite

`func (o *KbResearchResponseFamilyGroupsInner) SetCite(v string)`

SetCite sets Cite field to given value.


### GetHead

`func (o *KbResearchResponseFamilyGroupsInner) GetHead() string`

GetHead returns the Head field if non-nil, zero value otherwise.

### GetHeadOk

`func (o *KbResearchResponseFamilyGroupsInner) GetHeadOk() (*string, bool)`

GetHeadOk returns a tuple with the Head field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHead

`func (o *KbResearchResponseFamilyGroupsInner) SetHead(v string)`

SetHead sets Head field to given value.

### HasHead

`func (o *KbResearchResponseFamilyGroupsInner) HasHead() bool`

HasHead returns a boolean if a field has been set.

### GetRows

`func (o *KbResearchResponseFamilyGroupsInner) GetRows() []string`

GetRows returns the Rows field if non-nil, zero value otherwise.

### GetRowsOk

`func (o *KbResearchResponseFamilyGroupsInner) GetRowsOk() (*[]string, bool)`

GetRowsOk returns a tuple with the Rows field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRows

`func (o *KbResearchResponseFamilyGroupsInner) SetRows(v []string)`

SetRows sets Rows field to given value.


### GetAlso

`func (o *KbResearchResponseFamilyGroupsInner) GetAlso() []KbResearchResponseFamilyGroupsInnerAlsoInner`

GetAlso returns the Also field if non-nil, zero value otherwise.

### GetAlsoOk

`func (o *KbResearchResponseFamilyGroupsInner) GetAlsoOk() (*[]KbResearchResponseFamilyGroupsInnerAlsoInner, bool)`

GetAlsoOk returns a tuple with the Also field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAlso

`func (o *KbResearchResponseFamilyGroupsInner) SetAlso(v []KbResearchResponseFamilyGroupsInnerAlsoInner)`

SetAlso sets Also field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


