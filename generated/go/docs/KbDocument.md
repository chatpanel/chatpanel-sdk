# KbDocument

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** |  | 
**Pages** | **int32** |  | 
**Unread** | Pointer to **int32** | Pages past the reader&#39;s limit: in the file, not in the index (gateway 0.199.0+). | [optional] 
**Only** | Pointer to **string** | The pages that were read, when only some were asked for. | [optional] 
**Tables** | Pointer to [**KbDocumentTables**](KbDocumentTables.md) |  | [optional] 
**Guides** | Pointer to [**[]KbGuide**](KbGuide.md) |  | [optional] 
**Doubts** | Pointer to **[]int32** | Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight. | [optional] 
**OffPicture** | Pointer to **[]int32** | Pages whose words were read off a picture: a scan, or a page whose text layer is not words. | [optional] 
**SeenPages** | Pointer to [**[]KbDocumentSeenPagesInner**](KbDocumentSeenPagesInner.md) | Of them, those written out by the model the base names. | [optional] 
**Pictures** | Pointer to [**KbDocumentPictures**](KbDocumentPictures.md) |  | [optional] 
**Chunks** | **int32** | Passages. | 
**Type** | Pointer to **string** |  | [optional] 
**Source** | Pointer to [**KbDocumentSource**](KbDocumentSource.md) |  | [optional] 
**AddedAt** | Pointer to **int64** |  | [optional] 
**Work** | Pointer to **string** | What it is a version of. | [optional] 
**CheckedAt** | Pointer to **int64** | When the same content was last added again. | [optional] 
**ValidFrom** | Pointer to **string** |  | [optional] 
**ValidTo** | Pointer to **string** | The first day it no longer holds. | [optional] 
**Tags** | Pointer to **[]string** | The caller&#39;s own words for what it is — what &#x60;filters.tags&#x60;, a policy and &#x60;prefer&#x60; go by (gateway 0.207.0+). | [optional] 
**Proposed** | Pointer to **bool** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional] 
**Basis** | Pointer to **string** | What its dates rest on (gateway 0.207.0+). | [optional] 
**Official** | Pointer to **string** | Where it is published. | [optional] 
**Excluded** | Pointer to **bool** |  | [optional] 
**Standing** | Pointer to [**KbStanding**](KbStanding.md) |  | [optional] 
**Past** | Pointer to **bool** | Another version holds now, or it has ended: kept, and left out of a search that does not ask for it. | [optional] 

## Methods

### NewKbDocument

`func NewKbDocument(id string, title string, pages int32, chunks int32, ) *KbDocument`

NewKbDocument instantiates a new KbDocument object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbDocumentWithDefaults

`func NewKbDocumentWithDefaults() *KbDocument`

NewKbDocumentWithDefaults instantiates a new KbDocument object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbDocument) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbDocument) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbDocument) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *KbDocument) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbDocument) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbDocument) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetPages

`func (o *KbDocument) GetPages() int32`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *KbDocument) GetPagesOk() (*int32, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *KbDocument) SetPages(v int32)`

SetPages sets Pages field to given value.


### GetUnread

`func (o *KbDocument) GetUnread() int32`

GetUnread returns the Unread field if non-nil, zero value otherwise.

### GetUnreadOk

`func (o *KbDocument) GetUnreadOk() (*int32, bool)`

GetUnreadOk returns a tuple with the Unread field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnread

`func (o *KbDocument) SetUnread(v int32)`

SetUnread sets Unread field to given value.

### HasUnread

`func (o *KbDocument) HasUnread() bool`

HasUnread returns a boolean if a field has been set.

### GetOnly

`func (o *KbDocument) GetOnly() string`

GetOnly returns the Only field if non-nil, zero value otherwise.

### GetOnlyOk

`func (o *KbDocument) GetOnlyOk() (*string, bool)`

GetOnlyOk returns a tuple with the Only field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOnly

`func (o *KbDocument) SetOnly(v string)`

SetOnly sets Only field to given value.

### HasOnly

`func (o *KbDocument) HasOnly() bool`

HasOnly returns a boolean if a field has been set.

### GetTables

`func (o *KbDocument) GetTables() KbDocumentTables`

GetTables returns the Tables field if non-nil, zero value otherwise.

### GetTablesOk

`func (o *KbDocument) GetTablesOk() (*KbDocumentTables, bool)`

GetTablesOk returns a tuple with the Tables field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTables

`func (o *KbDocument) SetTables(v KbDocumentTables)`

SetTables sets Tables field to given value.

### HasTables

`func (o *KbDocument) HasTables() bool`

HasTables returns a boolean if a field has been set.

### GetGuides

`func (o *KbDocument) GetGuides() []KbGuide`

GetGuides returns the Guides field if non-nil, zero value otherwise.

### GetGuidesOk

`func (o *KbDocument) GetGuidesOk() (*[]KbGuide, bool)`

GetGuidesOk returns a tuple with the Guides field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGuides

`func (o *KbDocument) SetGuides(v []KbGuide)`

SetGuides sets Guides field to given value.

### HasGuides

`func (o *KbDocument) HasGuides() bool`

HasGuides returns a boolean if a field has been set.

### GetDoubts

`func (o *KbDocument) GetDoubts() []int32`

GetDoubts returns the Doubts field if non-nil, zero value otherwise.

### GetDoubtsOk

`func (o *KbDocument) GetDoubtsOk() (*[]int32, bool)`

GetDoubtsOk returns a tuple with the Doubts field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoubts

`func (o *KbDocument) SetDoubts(v []int32)`

SetDoubts sets Doubts field to given value.

### HasDoubts

`func (o *KbDocument) HasDoubts() bool`

HasDoubts returns a boolean if a field has been set.

### GetOffPicture

`func (o *KbDocument) GetOffPicture() []int32`

GetOffPicture returns the OffPicture field if non-nil, zero value otherwise.

### GetOffPictureOk

`func (o *KbDocument) GetOffPictureOk() (*[]int32, bool)`

GetOffPictureOk returns a tuple with the OffPicture field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOffPicture

`func (o *KbDocument) SetOffPicture(v []int32)`

SetOffPicture sets OffPicture field to given value.

### HasOffPicture

`func (o *KbDocument) HasOffPicture() bool`

HasOffPicture returns a boolean if a field has been set.

### GetSeenPages

`func (o *KbDocument) GetSeenPages() []KbDocumentSeenPagesInner`

GetSeenPages returns the SeenPages field if non-nil, zero value otherwise.

### GetSeenPagesOk

`func (o *KbDocument) GetSeenPagesOk() (*[]KbDocumentSeenPagesInner, bool)`

GetSeenPagesOk returns a tuple with the SeenPages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSeenPages

`func (o *KbDocument) SetSeenPages(v []KbDocumentSeenPagesInner)`

SetSeenPages sets SeenPages field to given value.

### HasSeenPages

`func (o *KbDocument) HasSeenPages() bool`

HasSeenPages returns a boolean if a field has been set.

### GetPictures

`func (o *KbDocument) GetPictures() KbDocumentPictures`

GetPictures returns the Pictures field if non-nil, zero value otherwise.

### GetPicturesOk

`func (o *KbDocument) GetPicturesOk() (*KbDocumentPictures, bool)`

GetPicturesOk returns a tuple with the Pictures field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPictures

`func (o *KbDocument) SetPictures(v KbDocumentPictures)`

SetPictures sets Pictures field to given value.

### HasPictures

`func (o *KbDocument) HasPictures() bool`

HasPictures returns a boolean if a field has been set.

### GetChunks

`func (o *KbDocument) GetChunks() int32`

GetChunks returns the Chunks field if non-nil, zero value otherwise.

### GetChunksOk

`func (o *KbDocument) GetChunksOk() (*int32, bool)`

GetChunksOk returns a tuple with the Chunks field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChunks

`func (o *KbDocument) SetChunks(v int32)`

SetChunks sets Chunks field to given value.


### GetType

`func (o *KbDocument) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *KbDocument) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *KbDocument) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *KbDocument) HasType() bool`

HasType returns a boolean if a field has been set.

### GetSource

`func (o *KbDocument) GetSource() KbDocumentSource`

GetSource returns the Source field if non-nil, zero value otherwise.

### GetSourceOk

`func (o *KbDocument) GetSourceOk() (*KbDocumentSource, bool)`

GetSourceOk returns a tuple with the Source field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSource

`func (o *KbDocument) SetSource(v KbDocumentSource)`

SetSource sets Source field to given value.

### HasSource

`func (o *KbDocument) HasSource() bool`

HasSource returns a boolean if a field has been set.

### GetAddedAt

`func (o *KbDocument) GetAddedAt() int64`

GetAddedAt returns the AddedAt field if non-nil, zero value otherwise.

### GetAddedAtOk

`func (o *KbDocument) GetAddedAtOk() (*int64, bool)`

GetAddedAtOk returns a tuple with the AddedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAddedAt

`func (o *KbDocument) SetAddedAt(v int64)`

SetAddedAt sets AddedAt field to given value.

### HasAddedAt

`func (o *KbDocument) HasAddedAt() bool`

HasAddedAt returns a boolean if a field has been set.

### GetWork

`func (o *KbDocument) GetWork() string`

GetWork returns the Work field if non-nil, zero value otherwise.

### GetWorkOk

`func (o *KbDocument) GetWorkOk() (*string, bool)`

GetWorkOk returns a tuple with the Work field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWork

`func (o *KbDocument) SetWork(v string)`

SetWork sets Work field to given value.

### HasWork

`func (o *KbDocument) HasWork() bool`

HasWork returns a boolean if a field has been set.

### GetCheckedAt

`func (o *KbDocument) GetCheckedAt() int64`

GetCheckedAt returns the CheckedAt field if non-nil, zero value otherwise.

### GetCheckedAtOk

`func (o *KbDocument) GetCheckedAtOk() (*int64, bool)`

GetCheckedAtOk returns a tuple with the CheckedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCheckedAt

`func (o *KbDocument) SetCheckedAt(v int64)`

SetCheckedAt sets CheckedAt field to given value.

### HasCheckedAt

`func (o *KbDocument) HasCheckedAt() bool`

HasCheckedAt returns a boolean if a field has been set.

### GetValidFrom

`func (o *KbDocument) GetValidFrom() string`

GetValidFrom returns the ValidFrom field if non-nil, zero value otherwise.

### GetValidFromOk

`func (o *KbDocument) GetValidFromOk() (*string, bool)`

GetValidFromOk returns a tuple with the ValidFrom field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValidFrom

`func (o *KbDocument) SetValidFrom(v string)`

SetValidFrom sets ValidFrom field to given value.

### HasValidFrom

`func (o *KbDocument) HasValidFrom() bool`

HasValidFrom returns a boolean if a field has been set.

### GetValidTo

`func (o *KbDocument) GetValidTo() string`

GetValidTo returns the ValidTo field if non-nil, zero value otherwise.

### GetValidToOk

`func (o *KbDocument) GetValidToOk() (*string, bool)`

GetValidToOk returns a tuple with the ValidTo field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValidTo

`func (o *KbDocument) SetValidTo(v string)`

SetValidTo sets ValidTo field to given value.

### HasValidTo

`func (o *KbDocument) HasValidTo() bool`

HasValidTo returns a boolean if a field has been set.

### GetTags

`func (o *KbDocument) GetTags() []string`

GetTags returns the Tags field if non-nil, zero value otherwise.

### GetTagsOk

`func (o *KbDocument) GetTagsOk() (*[]string, bool)`

GetTagsOk returns a tuple with the Tags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTags

`func (o *KbDocument) SetTags(v []string)`

SetTags sets Tags field to given value.

### HasTags

`func (o *KbDocument) HasTags() bool`

HasTags returns a boolean if a field has been set.

### GetProposed

`func (o *KbDocument) GetProposed() bool`

GetProposed returns the Proposed field if non-nil, zero value otherwise.

### GetProposedOk

`func (o *KbDocument) GetProposedOk() (*bool, bool)`

GetProposedOk returns a tuple with the Proposed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProposed

`func (o *KbDocument) SetProposed(v bool)`

SetProposed sets Proposed field to given value.

### HasProposed

`func (o *KbDocument) HasProposed() bool`

HasProposed returns a boolean if a field has been set.

### GetBasis

`func (o *KbDocument) GetBasis() string`

GetBasis returns the Basis field if non-nil, zero value otherwise.

### GetBasisOk

`func (o *KbDocument) GetBasisOk() (*string, bool)`

GetBasisOk returns a tuple with the Basis field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBasis

`func (o *KbDocument) SetBasis(v string)`

SetBasis sets Basis field to given value.

### HasBasis

`func (o *KbDocument) HasBasis() bool`

HasBasis returns a boolean if a field has been set.

### GetOfficial

`func (o *KbDocument) GetOfficial() string`

GetOfficial returns the Official field if non-nil, zero value otherwise.

### GetOfficialOk

`func (o *KbDocument) GetOfficialOk() (*string, bool)`

GetOfficialOk returns a tuple with the Official field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOfficial

`func (o *KbDocument) SetOfficial(v string)`

SetOfficial sets Official field to given value.

### HasOfficial

`func (o *KbDocument) HasOfficial() bool`

HasOfficial returns a boolean if a field has been set.

### GetExcluded

`func (o *KbDocument) GetExcluded() bool`

GetExcluded returns the Excluded field if non-nil, zero value otherwise.

### GetExcludedOk

`func (o *KbDocument) GetExcludedOk() (*bool, bool)`

GetExcludedOk returns a tuple with the Excluded field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExcluded

`func (o *KbDocument) SetExcluded(v bool)`

SetExcluded sets Excluded field to given value.

### HasExcluded

`func (o *KbDocument) HasExcluded() bool`

HasExcluded returns a boolean if a field has been set.

### GetStanding

`func (o *KbDocument) GetStanding() KbStanding`

GetStanding returns the Standing field if non-nil, zero value otherwise.

### GetStandingOk

`func (o *KbDocument) GetStandingOk() (*KbStanding, bool)`

GetStandingOk returns a tuple with the Standing field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStanding

`func (o *KbDocument) SetStanding(v KbStanding)`

SetStanding sets Standing field to given value.

### HasStanding

`func (o *KbDocument) HasStanding() bool`

HasStanding returns a boolean if a field has been set.

### GetPast

`func (o *KbDocument) GetPast() bool`

GetPast returns the Past field if non-nil, zero value otherwise.

### GetPastOk

`func (o *KbDocument) GetPastOk() (*bool, bool)`

GetPastOk returns a tuple with the Past field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPast

`func (o *KbDocument) SetPast(v bool)`

SetPast sets Past field to given value.

### HasPast

`func (o *KbDocument) HasPast() bool`

HasPast returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


