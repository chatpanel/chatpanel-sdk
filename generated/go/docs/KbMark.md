# KbMark

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Docs** | Pointer to **[]string** |  | [optional] 
**Urls** | Pointer to **[]string** | Every version of what is published there. | [optional] 
**WithTag** | Pointer to **string** |  | [optional] 
**Tags** | Pointer to **[]string** |  | [optional] 
**AddTags** | Pointer to **[]string** |  | [optional] 
**RemoveTags** | Pointer to **[]string** |  | [optional] 
**ValidFrom** | Pointer to **NullableString** |  | [optional] 
**ValidTo** | Pointer to **NullableString** |  | [optional] 
**Basis** | Pointer to **NullableString** | What the dates rest on. | [optional] 
**Proposed** | Pointer to **NullableBool** | Published, not adopted: it holds on no day. | [optional] 
**Excluded** | Pointer to **NullableBool** | Kept, and never read. | [optional] 
**Official** | Pointer to **NullableString** | Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused. | [optional] 
**Why** | Pointer to **NullableString** | Why it is excluded. | [optional] 
**Guides** | Pointer to [**[]KbGuideMark**](KbGuideMark.md) | Pages that say where the rest is, beyond those found; or one found that is none (&#x60;off&#x60;). Replaces what was said before. | [optional] 

## Methods

### NewKbMark

`func NewKbMark() *KbMark`

NewKbMark instantiates a new KbMark object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbMarkWithDefaults

`func NewKbMarkWithDefaults() *KbMark`

NewKbMarkWithDefaults instantiates a new KbMark object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetDocs

`func (o *KbMark) GetDocs() []string`

GetDocs returns the Docs field if non-nil, zero value otherwise.

### GetDocsOk

`func (o *KbMark) GetDocsOk() (*[]string, bool)`

GetDocsOk returns a tuple with the Docs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocs

`func (o *KbMark) SetDocs(v []string)`

SetDocs sets Docs field to given value.

### HasDocs

`func (o *KbMark) HasDocs() bool`

HasDocs returns a boolean if a field has been set.

### GetUrls

`func (o *KbMark) GetUrls() []string`

GetUrls returns the Urls field if non-nil, zero value otherwise.

### GetUrlsOk

`func (o *KbMark) GetUrlsOk() (*[]string, bool)`

GetUrlsOk returns a tuple with the Urls field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrls

`func (o *KbMark) SetUrls(v []string)`

SetUrls sets Urls field to given value.

### HasUrls

`func (o *KbMark) HasUrls() bool`

HasUrls returns a boolean if a field has been set.

### GetWithTag

`func (o *KbMark) GetWithTag() string`

GetWithTag returns the WithTag field if non-nil, zero value otherwise.

### GetWithTagOk

`func (o *KbMark) GetWithTagOk() (*string, bool)`

GetWithTagOk returns a tuple with the WithTag field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWithTag

`func (o *KbMark) SetWithTag(v string)`

SetWithTag sets WithTag field to given value.

### HasWithTag

`func (o *KbMark) HasWithTag() bool`

HasWithTag returns a boolean if a field has been set.

### GetTags

`func (o *KbMark) GetTags() []string`

GetTags returns the Tags field if non-nil, zero value otherwise.

### GetTagsOk

`func (o *KbMark) GetTagsOk() (*[]string, bool)`

GetTagsOk returns a tuple with the Tags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTags

`func (o *KbMark) SetTags(v []string)`

SetTags sets Tags field to given value.

### HasTags

`func (o *KbMark) HasTags() bool`

HasTags returns a boolean if a field has been set.

### SetTagsNil

`func (o *KbMark) SetTagsNil(b bool)`

 SetTagsNil sets the value for Tags to be an explicit nil

### UnsetTags
`func (o *KbMark) UnsetTags()`

UnsetTags ensures that no value is present for Tags, not even an explicit nil
### GetAddTags

`func (o *KbMark) GetAddTags() []string`

GetAddTags returns the AddTags field if non-nil, zero value otherwise.

### GetAddTagsOk

`func (o *KbMark) GetAddTagsOk() (*[]string, bool)`

GetAddTagsOk returns a tuple with the AddTags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAddTags

`func (o *KbMark) SetAddTags(v []string)`

SetAddTags sets AddTags field to given value.

### HasAddTags

`func (o *KbMark) HasAddTags() bool`

HasAddTags returns a boolean if a field has been set.

### GetRemoveTags

`func (o *KbMark) GetRemoveTags() []string`

GetRemoveTags returns the RemoveTags field if non-nil, zero value otherwise.

### GetRemoveTagsOk

`func (o *KbMark) GetRemoveTagsOk() (*[]string, bool)`

GetRemoveTagsOk returns a tuple with the RemoveTags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRemoveTags

`func (o *KbMark) SetRemoveTags(v []string)`

SetRemoveTags sets RemoveTags field to given value.

### HasRemoveTags

`func (o *KbMark) HasRemoveTags() bool`

HasRemoveTags returns a boolean if a field has been set.

### GetValidFrom

`func (o *KbMark) GetValidFrom() string`

GetValidFrom returns the ValidFrom field if non-nil, zero value otherwise.

### GetValidFromOk

`func (o *KbMark) GetValidFromOk() (*string, bool)`

GetValidFromOk returns a tuple with the ValidFrom field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValidFrom

`func (o *KbMark) SetValidFrom(v string)`

SetValidFrom sets ValidFrom field to given value.

### HasValidFrom

`func (o *KbMark) HasValidFrom() bool`

HasValidFrom returns a boolean if a field has been set.

### SetValidFromNil

`func (o *KbMark) SetValidFromNil(b bool)`

 SetValidFromNil sets the value for ValidFrom to be an explicit nil

### UnsetValidFrom
`func (o *KbMark) UnsetValidFrom()`

UnsetValidFrom ensures that no value is present for ValidFrom, not even an explicit nil
### GetValidTo

`func (o *KbMark) GetValidTo() string`

GetValidTo returns the ValidTo field if non-nil, zero value otherwise.

### GetValidToOk

`func (o *KbMark) GetValidToOk() (*string, bool)`

GetValidToOk returns a tuple with the ValidTo field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValidTo

`func (o *KbMark) SetValidTo(v string)`

SetValidTo sets ValidTo field to given value.

### HasValidTo

`func (o *KbMark) HasValidTo() bool`

HasValidTo returns a boolean if a field has been set.

### SetValidToNil

`func (o *KbMark) SetValidToNil(b bool)`

 SetValidToNil sets the value for ValidTo to be an explicit nil

### UnsetValidTo
`func (o *KbMark) UnsetValidTo()`

UnsetValidTo ensures that no value is present for ValidTo, not even an explicit nil
### GetBasis

`func (o *KbMark) GetBasis() string`

GetBasis returns the Basis field if non-nil, zero value otherwise.

### GetBasisOk

`func (o *KbMark) GetBasisOk() (*string, bool)`

GetBasisOk returns a tuple with the Basis field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBasis

`func (o *KbMark) SetBasis(v string)`

SetBasis sets Basis field to given value.

### HasBasis

`func (o *KbMark) HasBasis() bool`

HasBasis returns a boolean if a field has been set.

### SetBasisNil

`func (o *KbMark) SetBasisNil(b bool)`

 SetBasisNil sets the value for Basis to be an explicit nil

### UnsetBasis
`func (o *KbMark) UnsetBasis()`

UnsetBasis ensures that no value is present for Basis, not even an explicit nil
### GetProposed

`func (o *KbMark) GetProposed() bool`

GetProposed returns the Proposed field if non-nil, zero value otherwise.

### GetProposedOk

`func (o *KbMark) GetProposedOk() (*bool, bool)`

GetProposedOk returns a tuple with the Proposed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProposed

`func (o *KbMark) SetProposed(v bool)`

SetProposed sets Proposed field to given value.

### HasProposed

`func (o *KbMark) HasProposed() bool`

HasProposed returns a boolean if a field has been set.

### SetProposedNil

`func (o *KbMark) SetProposedNil(b bool)`

 SetProposedNil sets the value for Proposed to be an explicit nil

### UnsetProposed
`func (o *KbMark) UnsetProposed()`

UnsetProposed ensures that no value is present for Proposed, not even an explicit nil
### GetExcluded

`func (o *KbMark) GetExcluded() bool`

GetExcluded returns the Excluded field if non-nil, zero value otherwise.

### GetExcludedOk

`func (o *KbMark) GetExcludedOk() (*bool, bool)`

GetExcludedOk returns a tuple with the Excluded field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExcluded

`func (o *KbMark) SetExcluded(v bool)`

SetExcluded sets Excluded field to given value.

### HasExcluded

`func (o *KbMark) HasExcluded() bool`

HasExcluded returns a boolean if a field has been set.

### SetExcludedNil

`func (o *KbMark) SetExcludedNil(b bool)`

 SetExcludedNil sets the value for Excluded to be an explicit nil

### UnsetExcluded
`func (o *KbMark) UnsetExcluded()`

UnsetExcluded ensures that no value is present for Excluded, not even an explicit nil
### GetOfficial

`func (o *KbMark) GetOfficial() string`

GetOfficial returns the Official field if non-nil, zero value otherwise.

### GetOfficialOk

`func (o *KbMark) GetOfficialOk() (*string, bool)`

GetOfficialOk returns a tuple with the Official field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOfficial

`func (o *KbMark) SetOfficial(v string)`

SetOfficial sets Official field to given value.

### HasOfficial

`func (o *KbMark) HasOfficial() bool`

HasOfficial returns a boolean if a field has been set.

### SetOfficialNil

`func (o *KbMark) SetOfficialNil(b bool)`

 SetOfficialNil sets the value for Official to be an explicit nil

### UnsetOfficial
`func (o *KbMark) UnsetOfficial()`

UnsetOfficial ensures that no value is present for Official, not even an explicit nil
### GetWhy

`func (o *KbMark) GetWhy() string`

GetWhy returns the Why field if non-nil, zero value otherwise.

### GetWhyOk

`func (o *KbMark) GetWhyOk() (*string, bool)`

GetWhyOk returns a tuple with the Why field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhy

`func (o *KbMark) SetWhy(v string)`

SetWhy sets Why field to given value.

### HasWhy

`func (o *KbMark) HasWhy() bool`

HasWhy returns a boolean if a field has been set.

### SetWhyNil

`func (o *KbMark) SetWhyNil(b bool)`

 SetWhyNil sets the value for Why to be an explicit nil

### UnsetWhy
`func (o *KbMark) UnsetWhy()`

UnsetWhy ensures that no value is present for Why, not even an explicit nil
### GetGuides

`func (o *KbMark) GetGuides() []KbGuideMark`

GetGuides returns the Guides field if non-nil, zero value otherwise.

### GetGuidesOk

`func (o *KbMark) GetGuidesOk() (*[]KbGuideMark, bool)`

GetGuidesOk returns a tuple with the Guides field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGuides

`func (o *KbMark) SetGuides(v []KbGuideMark)`

SetGuides sets Guides field to given value.

### HasGuides

`func (o *KbMark) HasGuides() bool`

HasGuides returns a boolean if a field has been set.

### SetGuidesNil

`func (o *KbMark) SetGuidesNil(b bool)`

 SetGuidesNil sets the value for Guides to be an explicit nil

### UnsetGuides
`func (o *KbMark) UnsetGuides()`

UnsetGuides ensures that no value is present for Guides, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


