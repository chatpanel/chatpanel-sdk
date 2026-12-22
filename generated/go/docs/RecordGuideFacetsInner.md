# RecordGuideFacetsInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Facet** | **string** |  | 
**Label** | **string** |  | 
**Note** | Pointer to **string** |  | [optional] 
**Values** | [**[]RecordGuideFacetsInnerValuesInner**](RecordGuideFacetsInnerValuesInner.md) |  | 

## Methods

### NewRecordGuideFacetsInner

`func NewRecordGuideFacetsInner(facet string, label string, values []RecordGuideFacetsInnerValuesInner, ) *RecordGuideFacetsInner`

NewRecordGuideFacetsInner instantiates a new RecordGuideFacetsInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRecordGuideFacetsInnerWithDefaults

`func NewRecordGuideFacetsInnerWithDefaults() *RecordGuideFacetsInner`

NewRecordGuideFacetsInnerWithDefaults instantiates a new RecordGuideFacetsInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetFacet

`func (o *RecordGuideFacetsInner) GetFacet() string`

GetFacet returns the Facet field if non-nil, zero value otherwise.

### GetFacetOk

`func (o *RecordGuideFacetsInner) GetFacetOk() (*string, bool)`

GetFacetOk returns a tuple with the Facet field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFacet

`func (o *RecordGuideFacetsInner) SetFacet(v string)`

SetFacet sets Facet field to given value.


### GetLabel

`func (o *RecordGuideFacetsInner) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *RecordGuideFacetsInner) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *RecordGuideFacetsInner) SetLabel(v string)`

SetLabel sets Label field to given value.


### GetNote

`func (o *RecordGuideFacetsInner) GetNote() string`

GetNote returns the Note field if non-nil, zero value otherwise.

### GetNoteOk

`func (o *RecordGuideFacetsInner) GetNoteOk() (*string, bool)`

GetNoteOk returns a tuple with the Note field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNote

`func (o *RecordGuideFacetsInner) SetNote(v string)`

SetNote sets Note field to given value.

### HasNote

`func (o *RecordGuideFacetsInner) HasNote() bool`

HasNote returns a boolean if a field has been set.

### GetValues

`func (o *RecordGuideFacetsInner) GetValues() []RecordGuideFacetsInnerValuesInner`

GetValues returns the Values field if non-nil, zero value otherwise.

### GetValuesOk

`func (o *RecordGuideFacetsInner) GetValuesOk() (*[]RecordGuideFacetsInnerValuesInner, bool)`

GetValuesOk returns a tuple with the Values field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValues

`func (o *RecordGuideFacetsInner) SetValues(v []RecordGuideFacetsInnerValuesInner)`

SetValues sets Values field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


