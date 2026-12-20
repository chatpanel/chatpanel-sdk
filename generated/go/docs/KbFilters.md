# KbFilters

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Pages** | Pointer to **[]int32** |  | [optional] 
**Label** | Pointer to **string** |  | [optional] 
**Section** | Pointer to **string** |  | [optional] 
**Form** | Pointer to **string** |  | [optional] 
**Types** | Pointer to **[]string** |  | [optional] 
**Docs** | Pointer to **[]string** |  | [optional] 
**NotDocs** | Pointer to **[]string** | Never these (gateway 0.207.0+). | [optional] 
**Tags** | Pointer to **[]string** | Only documents with one of these tags (gateway 0.207.0+). | [optional] 
**NotTags** | Pointer to **[]string** | Never documents with one of these tags (gateway 0.207.0+). | [optional] 
**Policy** | Pointer to **string** | &#x60;off&#x60;: look past the base&#39;s saved policy (gateway 0.207.0+). | [optional] [default to "on"]
**AsOf** | Pointer to **string** | Read each document&#39;s version that held on this day (gateway 0.203.0+); without it, the one that holds now. | [optional] 
**Versions** | Pointer to **string** | &#x60;all&#x60;: every version, the past ones marked &#x60;past&#x60; (gateway 0.203.0+). | [optional] [default to "current"]

## Methods

### NewKbFilters

`func NewKbFilters() *KbFilters`

NewKbFilters instantiates a new KbFilters object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbFiltersWithDefaults

`func NewKbFiltersWithDefaults() *KbFilters`

NewKbFiltersWithDefaults instantiates a new KbFilters object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPages

`func (o *KbFilters) GetPages() []int32`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *KbFilters) GetPagesOk() (*[]int32, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *KbFilters) SetPages(v []int32)`

SetPages sets Pages field to given value.

### HasPages

`func (o *KbFilters) HasPages() bool`

HasPages returns a boolean if a field has been set.

### GetLabel

`func (o *KbFilters) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *KbFilters) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *KbFilters) SetLabel(v string)`

SetLabel sets Label field to given value.

### HasLabel

`func (o *KbFilters) HasLabel() bool`

HasLabel returns a boolean if a field has been set.

### GetSection

`func (o *KbFilters) GetSection() string`

GetSection returns the Section field if non-nil, zero value otherwise.

### GetSectionOk

`func (o *KbFilters) GetSectionOk() (*string, bool)`

GetSectionOk returns a tuple with the Section field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSection

`func (o *KbFilters) SetSection(v string)`

SetSection sets Section field to given value.

### HasSection

`func (o *KbFilters) HasSection() bool`

HasSection returns a boolean if a field has been set.

### GetForm

`func (o *KbFilters) GetForm() string`

GetForm returns the Form field if non-nil, zero value otherwise.

### GetFormOk

`func (o *KbFilters) GetFormOk() (*string, bool)`

GetFormOk returns a tuple with the Form field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetForm

`func (o *KbFilters) SetForm(v string)`

SetForm sets Form field to given value.

### HasForm

`func (o *KbFilters) HasForm() bool`

HasForm returns a boolean if a field has been set.

### GetTypes

`func (o *KbFilters) GetTypes() []string`

GetTypes returns the Types field if non-nil, zero value otherwise.

### GetTypesOk

`func (o *KbFilters) GetTypesOk() (*[]string, bool)`

GetTypesOk returns a tuple with the Types field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTypes

`func (o *KbFilters) SetTypes(v []string)`

SetTypes sets Types field to given value.

### HasTypes

`func (o *KbFilters) HasTypes() bool`

HasTypes returns a boolean if a field has been set.

### GetDocs

`func (o *KbFilters) GetDocs() []string`

GetDocs returns the Docs field if non-nil, zero value otherwise.

### GetDocsOk

`func (o *KbFilters) GetDocsOk() (*[]string, bool)`

GetDocsOk returns a tuple with the Docs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocs

`func (o *KbFilters) SetDocs(v []string)`

SetDocs sets Docs field to given value.

### HasDocs

`func (o *KbFilters) HasDocs() bool`

HasDocs returns a boolean if a field has been set.

### GetNotDocs

`func (o *KbFilters) GetNotDocs() []string`

GetNotDocs returns the NotDocs field if non-nil, zero value otherwise.

### GetNotDocsOk

`func (o *KbFilters) GetNotDocsOk() (*[]string, bool)`

GetNotDocsOk returns a tuple with the NotDocs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNotDocs

`func (o *KbFilters) SetNotDocs(v []string)`

SetNotDocs sets NotDocs field to given value.

### HasNotDocs

`func (o *KbFilters) HasNotDocs() bool`

HasNotDocs returns a boolean if a field has been set.

### GetTags

`func (o *KbFilters) GetTags() []string`

GetTags returns the Tags field if non-nil, zero value otherwise.

### GetTagsOk

`func (o *KbFilters) GetTagsOk() (*[]string, bool)`

GetTagsOk returns a tuple with the Tags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTags

`func (o *KbFilters) SetTags(v []string)`

SetTags sets Tags field to given value.

### HasTags

`func (o *KbFilters) HasTags() bool`

HasTags returns a boolean if a field has been set.

### GetNotTags

`func (o *KbFilters) GetNotTags() []string`

GetNotTags returns the NotTags field if non-nil, zero value otherwise.

### GetNotTagsOk

`func (o *KbFilters) GetNotTagsOk() (*[]string, bool)`

GetNotTagsOk returns a tuple with the NotTags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNotTags

`func (o *KbFilters) SetNotTags(v []string)`

SetNotTags sets NotTags field to given value.

### HasNotTags

`func (o *KbFilters) HasNotTags() bool`

HasNotTags returns a boolean if a field has been set.

### GetPolicy

`func (o *KbFilters) GetPolicy() string`

GetPolicy returns the Policy field if non-nil, zero value otherwise.

### GetPolicyOk

`func (o *KbFilters) GetPolicyOk() (*string, bool)`

GetPolicyOk returns a tuple with the Policy field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPolicy

`func (o *KbFilters) SetPolicy(v string)`

SetPolicy sets Policy field to given value.

### HasPolicy

`func (o *KbFilters) HasPolicy() bool`

HasPolicy returns a boolean if a field has been set.

### GetAsOf

`func (o *KbFilters) GetAsOf() string`

GetAsOf returns the AsOf field if non-nil, zero value otherwise.

### GetAsOfOk

`func (o *KbFilters) GetAsOfOk() (*string, bool)`

GetAsOfOk returns a tuple with the AsOf field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAsOf

`func (o *KbFilters) SetAsOf(v string)`

SetAsOf sets AsOf field to given value.

### HasAsOf

`func (o *KbFilters) HasAsOf() bool`

HasAsOf returns a boolean if a field has been set.

### GetVersions

`func (o *KbFilters) GetVersions() string`

GetVersions returns the Versions field if non-nil, zero value otherwise.

### GetVersionsOk

`func (o *KbFilters) GetVersionsOk() (*string, bool)`

GetVersionsOk returns a tuple with the Versions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVersions

`func (o *KbFilters) SetVersions(v string)`

SetVersions sets Versions field to given value.

### HasVersions

`func (o *KbFilters) HasVersions() bool`

HasVersions returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


