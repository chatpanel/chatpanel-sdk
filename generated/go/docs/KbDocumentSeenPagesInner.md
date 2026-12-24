# KbDocumentSeenPagesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Page** | **int32** |  | 
**Shared** | **float32** | Of the words OCR read there, the share the model&#39;s page has too (0 to 1). | 
**Witness** | **int32** | How many words OCR read. With few, nothing speaks for or against the page. | 

## Methods

### NewKbDocumentSeenPagesInner

`func NewKbDocumentSeenPagesInner(page int32, shared float32, witness int32, ) *KbDocumentSeenPagesInner`

NewKbDocumentSeenPagesInner instantiates a new KbDocumentSeenPagesInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbDocumentSeenPagesInnerWithDefaults

`func NewKbDocumentSeenPagesInnerWithDefaults() *KbDocumentSeenPagesInner`

NewKbDocumentSeenPagesInnerWithDefaults instantiates a new KbDocumentSeenPagesInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPage

`func (o *KbDocumentSeenPagesInner) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbDocumentSeenPagesInner) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbDocumentSeenPagesInner) SetPage(v int32)`

SetPage sets Page field to given value.


### GetShared

`func (o *KbDocumentSeenPagesInner) GetShared() float32`

GetShared returns the Shared field if non-nil, zero value otherwise.

### GetSharedOk

`func (o *KbDocumentSeenPagesInner) GetSharedOk() (*float32, bool)`

GetSharedOk returns a tuple with the Shared field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetShared

`func (o *KbDocumentSeenPagesInner) SetShared(v float32)`

SetShared sets Shared field to given value.


### GetWitness

`func (o *KbDocumentSeenPagesInner) GetWitness() int32`

GetWitness returns the Witness field if non-nil, zero value otherwise.

### GetWitnessOk

`func (o *KbDocumentSeenPagesInner) GetWitnessOk() (*int32, bool)`

GetWitnessOk returns a tuple with the Witness field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWitness

`func (o *KbDocumentSeenPagesInner) SetWitness(v int32)`

SetWitness sets Witness field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


