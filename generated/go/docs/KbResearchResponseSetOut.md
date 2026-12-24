# KbResearchResponseSetOut

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Doc** | **string** |  | 
**K** | Pointer to **string** | The view key for links into the document, when this gateway signs them. | [optional] 
**Page** | **int32** |  | 
**Section** | **string** |  | 
**Cite** | **string** |  | 
**Ids** | **[]string** | Its passages, in the document&#39;s order. | 
**N** | Pointer to **int32** | How many rows its list has. | [optional] 
**Marks** | Pointer to **[]string** | The short name each row gives. | [optional] 

## Methods

### NewKbResearchResponseSetOut

`func NewKbResearchResponseSetOut(doc string, page int32, section string, cite string, ids []string, ) *KbResearchResponseSetOut`

NewKbResearchResponseSetOut instantiates a new KbResearchResponseSetOut object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbResearchResponseSetOutWithDefaults

`func NewKbResearchResponseSetOutWithDefaults() *KbResearchResponseSetOut`

NewKbResearchResponseSetOutWithDefaults instantiates a new KbResearchResponseSetOut object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetDoc

`func (o *KbResearchResponseSetOut) GetDoc() string`

GetDoc returns the Doc field if non-nil, zero value otherwise.

### GetDocOk

`func (o *KbResearchResponseSetOut) GetDocOk() (*string, bool)`

GetDocOk returns a tuple with the Doc field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoc

`func (o *KbResearchResponseSetOut) SetDoc(v string)`

SetDoc sets Doc field to given value.


### GetK

`func (o *KbResearchResponseSetOut) GetK() string`

GetK returns the K field if non-nil, zero value otherwise.

### GetKOk

`func (o *KbResearchResponseSetOut) GetKOk() (*string, bool)`

GetKOk returns a tuple with the K field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetK

`func (o *KbResearchResponseSetOut) SetK(v string)`

SetK sets K field to given value.

### HasK

`func (o *KbResearchResponseSetOut) HasK() bool`

HasK returns a boolean if a field has been set.

### GetPage

`func (o *KbResearchResponseSetOut) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbResearchResponseSetOut) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbResearchResponseSetOut) SetPage(v int32)`

SetPage sets Page field to given value.


### GetSection

`func (o *KbResearchResponseSetOut) GetSection() string`

GetSection returns the Section field if non-nil, zero value otherwise.

### GetSectionOk

`func (o *KbResearchResponseSetOut) GetSectionOk() (*string, bool)`

GetSectionOk returns a tuple with the Section field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSection

`func (o *KbResearchResponseSetOut) SetSection(v string)`

SetSection sets Section field to given value.


### GetCite

`func (o *KbResearchResponseSetOut) GetCite() string`

GetCite returns the Cite field if non-nil, zero value otherwise.

### GetCiteOk

`func (o *KbResearchResponseSetOut) GetCiteOk() (*string, bool)`

GetCiteOk returns a tuple with the Cite field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCite

`func (o *KbResearchResponseSetOut) SetCite(v string)`

SetCite sets Cite field to given value.


### GetIds

`func (o *KbResearchResponseSetOut) GetIds() []string`

GetIds returns the Ids field if non-nil, zero value otherwise.

### GetIdsOk

`func (o *KbResearchResponseSetOut) GetIdsOk() (*[]string, bool)`

GetIdsOk returns a tuple with the Ids field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIds

`func (o *KbResearchResponseSetOut) SetIds(v []string)`

SetIds sets Ids field to given value.


### GetN

`func (o *KbResearchResponseSetOut) GetN() int32`

GetN returns the N field if non-nil, zero value otherwise.

### GetNOk

`func (o *KbResearchResponseSetOut) GetNOk() (*int32, bool)`

GetNOk returns a tuple with the N field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetN

`func (o *KbResearchResponseSetOut) SetN(v int32)`

SetN sets N field to given value.

### HasN

`func (o *KbResearchResponseSetOut) HasN() bool`

HasN returns a boolean if a field has been set.

### GetMarks

`func (o *KbResearchResponseSetOut) GetMarks() []string`

GetMarks returns the Marks field if non-nil, zero value otherwise.

### GetMarksOk

`func (o *KbResearchResponseSetOut) GetMarksOk() (*[]string, bool)`

GetMarksOk returns a tuple with the Marks field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMarks

`func (o *KbResearchResponseSetOut) SetMarks(v []string)`

SetMarks sets Marks field to given value.

### HasMarks

`func (o *KbResearchResponseSetOut) HasMarks() bool`

HasMarks returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


