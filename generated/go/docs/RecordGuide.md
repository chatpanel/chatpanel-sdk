# RecordGuide

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Scope** | Pointer to [**RecordGuideScope**](RecordGuideScope.md) |  | [optional] 
**Facets** | Pointer to [**[]RecordGuideFacetsInner**](RecordGuideFacetsInner.md) |  | [optional] 
**Decided** | Pointer to **[]map[string]interface{}** |  | [optional] 
**Owed** | Pointer to **[]map[string]interface{}** |  | [optional] 
**Disputed** | Pointer to **[]map[string]interface{}** |  | [optional] 
**Open** | Pointer to **[]map[string]interface{}** |  | [optional] 
**Drove** | Pointer to **[]map[string]interface{}** |  | [optional] 
**Exchanges** | Pointer to **[]map[string]interface{}** |  | [optional] 
**Drew** | Pointer to **[]map[string]interface{}** |  | [optional] 
**Note** | Pointer to **string** |  | [optional] 

## Methods

### NewRecordGuide

`func NewRecordGuide() *RecordGuide`

NewRecordGuide instantiates a new RecordGuide object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRecordGuideWithDefaults

`func NewRecordGuideWithDefaults() *RecordGuide`

NewRecordGuideWithDefaults instantiates a new RecordGuide object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetScope

`func (o *RecordGuide) GetScope() RecordGuideScope`

GetScope returns the Scope field if non-nil, zero value otherwise.

### GetScopeOk

`func (o *RecordGuide) GetScopeOk() (*RecordGuideScope, bool)`

GetScopeOk returns a tuple with the Scope field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScope

`func (o *RecordGuide) SetScope(v RecordGuideScope)`

SetScope sets Scope field to given value.

### HasScope

`func (o *RecordGuide) HasScope() bool`

HasScope returns a boolean if a field has been set.

### GetFacets

`func (o *RecordGuide) GetFacets() []RecordGuideFacetsInner`

GetFacets returns the Facets field if non-nil, zero value otherwise.

### GetFacetsOk

`func (o *RecordGuide) GetFacetsOk() (*[]RecordGuideFacetsInner, bool)`

GetFacetsOk returns a tuple with the Facets field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFacets

`func (o *RecordGuide) SetFacets(v []RecordGuideFacetsInner)`

SetFacets sets Facets field to given value.

### HasFacets

`func (o *RecordGuide) HasFacets() bool`

HasFacets returns a boolean if a field has been set.

### GetDecided

`func (o *RecordGuide) GetDecided() []map[string]interface{}`

GetDecided returns the Decided field if non-nil, zero value otherwise.

### GetDecidedOk

`func (o *RecordGuide) GetDecidedOk() (*[]map[string]interface{}, bool)`

GetDecidedOk returns a tuple with the Decided field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDecided

`func (o *RecordGuide) SetDecided(v []map[string]interface{})`

SetDecided sets Decided field to given value.

### HasDecided

`func (o *RecordGuide) HasDecided() bool`

HasDecided returns a boolean if a field has been set.

### GetOwed

`func (o *RecordGuide) GetOwed() []map[string]interface{}`

GetOwed returns the Owed field if non-nil, zero value otherwise.

### GetOwedOk

`func (o *RecordGuide) GetOwedOk() (*[]map[string]interface{}, bool)`

GetOwedOk returns a tuple with the Owed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOwed

`func (o *RecordGuide) SetOwed(v []map[string]interface{})`

SetOwed sets Owed field to given value.

### HasOwed

`func (o *RecordGuide) HasOwed() bool`

HasOwed returns a boolean if a field has been set.

### GetDisputed

`func (o *RecordGuide) GetDisputed() []map[string]interface{}`

GetDisputed returns the Disputed field if non-nil, zero value otherwise.

### GetDisputedOk

`func (o *RecordGuide) GetDisputedOk() (*[]map[string]interface{}, bool)`

GetDisputedOk returns a tuple with the Disputed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDisputed

`func (o *RecordGuide) SetDisputed(v []map[string]interface{})`

SetDisputed sets Disputed field to given value.

### HasDisputed

`func (o *RecordGuide) HasDisputed() bool`

HasDisputed returns a boolean if a field has been set.

### GetOpen

`func (o *RecordGuide) GetOpen() []map[string]interface{}`

GetOpen returns the Open field if non-nil, zero value otherwise.

### GetOpenOk

`func (o *RecordGuide) GetOpenOk() (*[]map[string]interface{}, bool)`

GetOpenOk returns a tuple with the Open field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOpen

`func (o *RecordGuide) SetOpen(v []map[string]interface{})`

SetOpen sets Open field to given value.

### HasOpen

`func (o *RecordGuide) HasOpen() bool`

HasOpen returns a boolean if a field has been set.

### GetDrove

`func (o *RecordGuide) GetDrove() []map[string]interface{}`

GetDrove returns the Drove field if non-nil, zero value otherwise.

### GetDroveOk

`func (o *RecordGuide) GetDroveOk() (*[]map[string]interface{}, bool)`

GetDroveOk returns a tuple with the Drove field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDrove

`func (o *RecordGuide) SetDrove(v []map[string]interface{})`

SetDrove sets Drove field to given value.

### HasDrove

`func (o *RecordGuide) HasDrove() bool`

HasDrove returns a boolean if a field has been set.

### GetExchanges

`func (o *RecordGuide) GetExchanges() []map[string]interface{}`

GetExchanges returns the Exchanges field if non-nil, zero value otherwise.

### GetExchangesOk

`func (o *RecordGuide) GetExchangesOk() (*[]map[string]interface{}, bool)`

GetExchangesOk returns a tuple with the Exchanges field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExchanges

`func (o *RecordGuide) SetExchanges(v []map[string]interface{})`

SetExchanges sets Exchanges field to given value.

### HasExchanges

`func (o *RecordGuide) HasExchanges() bool`

HasExchanges returns a boolean if a field has been set.

### GetDrew

`func (o *RecordGuide) GetDrew() []map[string]interface{}`

GetDrew returns the Drew field if non-nil, zero value otherwise.

### GetDrewOk

`func (o *RecordGuide) GetDrewOk() (*[]map[string]interface{}, bool)`

GetDrewOk returns a tuple with the Drew field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDrew

`func (o *RecordGuide) SetDrew(v []map[string]interface{})`

SetDrew sets Drew field to given value.

### HasDrew

`func (o *RecordGuide) HasDrew() bool`

HasDrew returns a boolean if a field has been set.

### GetNote

`func (o *RecordGuide) GetNote() string`

GetNote returns the Note field if non-nil, zero value otherwise.

### GetNoteOk

`func (o *RecordGuide) GetNoteOk() (*string, bool)`

GetNoteOk returns a tuple with the Note field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNote

`func (o *RecordGuide) SetNote(v string)`

SetNote sets Note field to given value.

### HasNote

`func (o *RecordGuide) HasNote() bool`

HasNote returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


