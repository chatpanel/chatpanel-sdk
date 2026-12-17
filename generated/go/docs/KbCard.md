# KbCard

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Name** | **string** |  | 
**Kind** | **string** | &#x60;team&#x60;: copied from a bucket by revision; &#x60;remote&#x60;: held on another gateway. | 
**Gateway** | Pointer to **string** | The gateway that holds a remote base. | [optional] 
**Docs** | Pointer to **int32** |  | [optional] 
**Pages** | Pointer to **int32** |  | [optional] 
**Chunks** | Pointer to **int32** |  | [optional] 
**Vectors** | Pointer to **int32** |  | [optional] 
**Entities** | Pointer to **int32** |  | [optional] 
**Notes** | Pointer to **int32** |  | [optional] 
**Coverage** | Pointer to **int32** | Percent of passages meaning search reaches. | [optional] 
**Types** | Pointer to [**[]KbCardTypesInner**](KbCardTypesInner.md) |  | [optional] 
**Records** | Pointer to [**KbRecordCounts**](KbRecordCounts.md) |  | [optional] 
**Strip** | Pointer to [**[]KbCardStripInner**](KbCardStripInner.md) |  | [optional] 
**Health** | Pointer to [**[]KbCardHealthInner**](KbCardHealthInner.md) |  | [optional] 
**Pill** | Pointer to [**KbCardPill**](KbCardPill.md) |  | [optional] 
**UpdatedAt** | Pointer to **int64** |  | [optional] 
**SyncedAt** | Pointer to **int64** |  | [optional] 
**Team** | Pointer to [**KbCardTeam**](KbCardTeam.md) |  | [optional] 
**Reveal** | Pointer to **bool** | Whether this computer has a file to show. | [optional] 

## Methods

### NewKbCard

`func NewKbCard(id string, name string, kind string, ) *KbCard`

NewKbCard instantiates a new KbCard object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbCardWithDefaults

`func NewKbCardWithDefaults() *KbCard`

NewKbCardWithDefaults instantiates a new KbCard object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbCard) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbCard) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbCard) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *KbCard) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *KbCard) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *KbCard) SetName(v string)`

SetName sets Name field to given value.


### GetKind

`func (o *KbCard) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *KbCard) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *KbCard) SetKind(v string)`

SetKind sets Kind field to given value.


### GetGateway

`func (o *KbCard) GetGateway() string`

GetGateway returns the Gateway field if non-nil, zero value otherwise.

### GetGatewayOk

`func (o *KbCard) GetGatewayOk() (*string, bool)`

GetGatewayOk returns a tuple with the Gateway field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGateway

`func (o *KbCard) SetGateway(v string)`

SetGateway sets Gateway field to given value.

### HasGateway

`func (o *KbCard) HasGateway() bool`

HasGateway returns a boolean if a field has been set.

### GetDocs

`func (o *KbCard) GetDocs() int32`

GetDocs returns the Docs field if non-nil, zero value otherwise.

### GetDocsOk

`func (o *KbCard) GetDocsOk() (*int32, bool)`

GetDocsOk returns a tuple with the Docs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocs

`func (o *KbCard) SetDocs(v int32)`

SetDocs sets Docs field to given value.

### HasDocs

`func (o *KbCard) HasDocs() bool`

HasDocs returns a boolean if a field has been set.

### GetPages

`func (o *KbCard) GetPages() int32`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *KbCard) GetPagesOk() (*int32, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *KbCard) SetPages(v int32)`

SetPages sets Pages field to given value.

### HasPages

`func (o *KbCard) HasPages() bool`

HasPages returns a boolean if a field has been set.

### GetChunks

`func (o *KbCard) GetChunks() int32`

GetChunks returns the Chunks field if non-nil, zero value otherwise.

### GetChunksOk

`func (o *KbCard) GetChunksOk() (*int32, bool)`

GetChunksOk returns a tuple with the Chunks field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChunks

`func (o *KbCard) SetChunks(v int32)`

SetChunks sets Chunks field to given value.

### HasChunks

`func (o *KbCard) HasChunks() bool`

HasChunks returns a boolean if a field has been set.

### GetVectors

`func (o *KbCard) GetVectors() int32`

GetVectors returns the Vectors field if non-nil, zero value otherwise.

### GetVectorsOk

`func (o *KbCard) GetVectorsOk() (*int32, bool)`

GetVectorsOk returns a tuple with the Vectors field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVectors

`func (o *KbCard) SetVectors(v int32)`

SetVectors sets Vectors field to given value.

### HasVectors

`func (o *KbCard) HasVectors() bool`

HasVectors returns a boolean if a field has been set.

### GetEntities

`func (o *KbCard) GetEntities() int32`

GetEntities returns the Entities field if non-nil, zero value otherwise.

### GetEntitiesOk

`func (o *KbCard) GetEntitiesOk() (*int32, bool)`

GetEntitiesOk returns a tuple with the Entities field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEntities

`func (o *KbCard) SetEntities(v int32)`

SetEntities sets Entities field to given value.

### HasEntities

`func (o *KbCard) HasEntities() bool`

HasEntities returns a boolean if a field has been set.

### GetNotes

`func (o *KbCard) GetNotes() int32`

GetNotes returns the Notes field if non-nil, zero value otherwise.

### GetNotesOk

`func (o *KbCard) GetNotesOk() (*int32, bool)`

GetNotesOk returns a tuple with the Notes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNotes

`func (o *KbCard) SetNotes(v int32)`

SetNotes sets Notes field to given value.

### HasNotes

`func (o *KbCard) HasNotes() bool`

HasNotes returns a boolean if a field has been set.

### GetCoverage

`func (o *KbCard) GetCoverage() int32`

GetCoverage returns the Coverage field if non-nil, zero value otherwise.

### GetCoverageOk

`func (o *KbCard) GetCoverageOk() (*int32, bool)`

GetCoverageOk returns a tuple with the Coverage field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCoverage

`func (o *KbCard) SetCoverage(v int32)`

SetCoverage sets Coverage field to given value.

### HasCoverage

`func (o *KbCard) HasCoverage() bool`

HasCoverage returns a boolean if a field has been set.

### GetTypes

`func (o *KbCard) GetTypes() []KbCardTypesInner`

GetTypes returns the Types field if non-nil, zero value otherwise.

### GetTypesOk

`func (o *KbCard) GetTypesOk() (*[]KbCardTypesInner, bool)`

GetTypesOk returns a tuple with the Types field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTypes

`func (o *KbCard) SetTypes(v []KbCardTypesInner)`

SetTypes sets Types field to given value.

### HasTypes

`func (o *KbCard) HasTypes() bool`

HasTypes returns a boolean if a field has been set.

### GetRecords

`func (o *KbCard) GetRecords() KbRecordCounts`

GetRecords returns the Records field if non-nil, zero value otherwise.

### GetRecordsOk

`func (o *KbCard) GetRecordsOk() (*KbRecordCounts, bool)`

GetRecordsOk returns a tuple with the Records field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRecords

`func (o *KbCard) SetRecords(v KbRecordCounts)`

SetRecords sets Records field to given value.

### HasRecords

`func (o *KbCard) HasRecords() bool`

HasRecords returns a boolean if a field has been set.

### GetStrip

`func (o *KbCard) GetStrip() []KbCardStripInner`

GetStrip returns the Strip field if non-nil, zero value otherwise.

### GetStripOk

`func (o *KbCard) GetStripOk() (*[]KbCardStripInner, bool)`

GetStripOk returns a tuple with the Strip field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStrip

`func (o *KbCard) SetStrip(v []KbCardStripInner)`

SetStrip sets Strip field to given value.

### HasStrip

`func (o *KbCard) HasStrip() bool`

HasStrip returns a boolean if a field has been set.

### GetHealth

`func (o *KbCard) GetHealth() []KbCardHealthInner`

GetHealth returns the Health field if non-nil, zero value otherwise.

### GetHealthOk

`func (o *KbCard) GetHealthOk() (*[]KbCardHealthInner, bool)`

GetHealthOk returns a tuple with the Health field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHealth

`func (o *KbCard) SetHealth(v []KbCardHealthInner)`

SetHealth sets Health field to given value.

### HasHealth

`func (o *KbCard) HasHealth() bool`

HasHealth returns a boolean if a field has been set.

### GetPill

`func (o *KbCard) GetPill() KbCardPill`

GetPill returns the Pill field if non-nil, zero value otherwise.

### GetPillOk

`func (o *KbCard) GetPillOk() (*KbCardPill, bool)`

GetPillOk returns a tuple with the Pill field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPill

`func (o *KbCard) SetPill(v KbCardPill)`

SetPill sets Pill field to given value.

### HasPill

`func (o *KbCard) HasPill() bool`

HasPill returns a boolean if a field has been set.

### GetUpdatedAt

`func (o *KbCard) GetUpdatedAt() int64`

GetUpdatedAt returns the UpdatedAt field if non-nil, zero value otherwise.

### GetUpdatedAtOk

`func (o *KbCard) GetUpdatedAtOk() (*int64, bool)`

GetUpdatedAtOk returns a tuple with the UpdatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUpdatedAt

`func (o *KbCard) SetUpdatedAt(v int64)`

SetUpdatedAt sets UpdatedAt field to given value.

### HasUpdatedAt

`func (o *KbCard) HasUpdatedAt() bool`

HasUpdatedAt returns a boolean if a field has been set.

### GetSyncedAt

`func (o *KbCard) GetSyncedAt() int64`

GetSyncedAt returns the SyncedAt field if non-nil, zero value otherwise.

### GetSyncedAtOk

`func (o *KbCard) GetSyncedAtOk() (*int64, bool)`

GetSyncedAtOk returns a tuple with the SyncedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSyncedAt

`func (o *KbCard) SetSyncedAt(v int64)`

SetSyncedAt sets SyncedAt field to given value.

### HasSyncedAt

`func (o *KbCard) HasSyncedAt() bool`

HasSyncedAt returns a boolean if a field has been set.

### GetTeam

`func (o *KbCard) GetTeam() KbCardTeam`

GetTeam returns the Team field if non-nil, zero value otherwise.

### GetTeamOk

`func (o *KbCard) GetTeamOk() (*KbCardTeam, bool)`

GetTeamOk returns a tuple with the Team field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTeam

`func (o *KbCard) SetTeam(v KbCardTeam)`

SetTeam sets Team field to given value.

### HasTeam

`func (o *KbCard) HasTeam() bool`

HasTeam returns a boolean if a field has been set.

### GetReveal

`func (o *KbCard) GetReveal() bool`

GetReveal returns the Reveal field if non-nil, zero value otherwise.

### GetRevealOk

`func (o *KbCard) GetRevealOk() (*bool, bool)`

GetRevealOk returns a tuple with the Reveal field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReveal

`func (o *KbCard) SetReveal(v bool)`

SetReveal sets Reveal field to given value.

### HasReveal

`func (o *KbCard) HasReveal() bool`

HasReveal returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


