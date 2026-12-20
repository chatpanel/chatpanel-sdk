# KbAddFile

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Path** | **string** |  | 
**Title** | Pointer to **string** |  | [optional] 
**Url** | Pointer to **string** | The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+). | [optional] 
**Pages** | Pointer to **string** | Read only these pages of it — &#x60;1-386&#x60;, &#x60;2, 10-14&#x60;; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+). | [optional] 
**Work** | Pointer to **string** | What it is a version of, when its address does not say: editions published at addresses of their own. | [optional] 
**ValidFrom** | Pointer to **string** | The day it took effect. Without one, the day it was first added stands in. | [optional] 
**ValidTo** | Pointer to **string** | The first day it no longer holds. | [optional] 
**Tags** | Pointer to **[]string** | The caller&#39;s own words for what it is — what &#x60;filters.tags&#x60;, a policy and &#x60;prefer&#x60; go by (gateway 0.207.0+). | [optional] 
**Proposed** | Pointer to **bool** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional] 
**Basis** | Pointer to **string** | What its dates rest on (gateway 0.207.0+). | [optional] 

## Methods

### NewKbAddFile

`func NewKbAddFile(path string, ) *KbAddFile`

NewKbAddFile instantiates a new KbAddFile object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbAddFileWithDefaults

`func NewKbAddFileWithDefaults() *KbAddFile`

NewKbAddFileWithDefaults instantiates a new KbAddFile object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPath

`func (o *KbAddFile) GetPath() string`

GetPath returns the Path field if non-nil, zero value otherwise.

### GetPathOk

`func (o *KbAddFile) GetPathOk() (*string, bool)`

GetPathOk returns a tuple with the Path field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPath

`func (o *KbAddFile) SetPath(v string)`

SetPath sets Path field to given value.


### GetTitle

`func (o *KbAddFile) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbAddFile) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbAddFile) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbAddFile) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetUrl

`func (o *KbAddFile) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *KbAddFile) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *KbAddFile) SetUrl(v string)`

SetUrl sets Url field to given value.

### HasUrl

`func (o *KbAddFile) HasUrl() bool`

HasUrl returns a boolean if a field has been set.

### GetPages

`func (o *KbAddFile) GetPages() string`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *KbAddFile) GetPagesOk() (*string, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *KbAddFile) SetPages(v string)`

SetPages sets Pages field to given value.

### HasPages

`func (o *KbAddFile) HasPages() bool`

HasPages returns a boolean if a field has been set.

### GetWork

`func (o *KbAddFile) GetWork() string`

GetWork returns the Work field if non-nil, zero value otherwise.

### GetWorkOk

`func (o *KbAddFile) GetWorkOk() (*string, bool)`

GetWorkOk returns a tuple with the Work field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWork

`func (o *KbAddFile) SetWork(v string)`

SetWork sets Work field to given value.

### HasWork

`func (o *KbAddFile) HasWork() bool`

HasWork returns a boolean if a field has been set.

### GetValidFrom

`func (o *KbAddFile) GetValidFrom() string`

GetValidFrom returns the ValidFrom field if non-nil, zero value otherwise.

### GetValidFromOk

`func (o *KbAddFile) GetValidFromOk() (*string, bool)`

GetValidFromOk returns a tuple with the ValidFrom field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValidFrom

`func (o *KbAddFile) SetValidFrom(v string)`

SetValidFrom sets ValidFrom field to given value.

### HasValidFrom

`func (o *KbAddFile) HasValidFrom() bool`

HasValidFrom returns a boolean if a field has been set.

### GetValidTo

`func (o *KbAddFile) GetValidTo() string`

GetValidTo returns the ValidTo field if non-nil, zero value otherwise.

### GetValidToOk

`func (o *KbAddFile) GetValidToOk() (*string, bool)`

GetValidToOk returns a tuple with the ValidTo field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValidTo

`func (o *KbAddFile) SetValidTo(v string)`

SetValidTo sets ValidTo field to given value.

### HasValidTo

`func (o *KbAddFile) HasValidTo() bool`

HasValidTo returns a boolean if a field has been set.

### GetTags

`func (o *KbAddFile) GetTags() []string`

GetTags returns the Tags field if non-nil, zero value otherwise.

### GetTagsOk

`func (o *KbAddFile) GetTagsOk() (*[]string, bool)`

GetTagsOk returns a tuple with the Tags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTags

`func (o *KbAddFile) SetTags(v []string)`

SetTags sets Tags field to given value.

### HasTags

`func (o *KbAddFile) HasTags() bool`

HasTags returns a boolean if a field has been set.

### GetProposed

`func (o *KbAddFile) GetProposed() bool`

GetProposed returns the Proposed field if non-nil, zero value otherwise.

### GetProposedOk

`func (o *KbAddFile) GetProposedOk() (*bool, bool)`

GetProposedOk returns a tuple with the Proposed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProposed

`func (o *KbAddFile) SetProposed(v bool)`

SetProposed sets Proposed field to given value.

### HasProposed

`func (o *KbAddFile) HasProposed() bool`

HasProposed returns a boolean if a field has been set.

### GetBasis

`func (o *KbAddFile) GetBasis() string`

GetBasis returns the Basis field if non-nil, zero value otherwise.

### GetBasisOk

`func (o *KbAddFile) GetBasisOk() (*string, bool)`

GetBasisOk returns a tuple with the Basis field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBasis

`func (o *KbAddFile) SetBasis(v string)`

SetBasis sets Basis field to given value.

### HasBasis

`func (o *KbAddFile) HasBasis() bool`

HasBasis returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


