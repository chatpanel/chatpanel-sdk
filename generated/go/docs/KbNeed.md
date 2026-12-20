# KbNeed

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ref** | **string** | As a person would say it: &#x60;Ordinance 127376&#x60;. | 
**Kind** | **string** |  | 
**Number** | **string** |  | 
**Key** | **string** |  | 
**Document** | Pointer to **bool** | A document of its own, not a section. | [optional] 
**From** | **string** | The passage that sends there. | 
**Why** | **string** | Its words. | 
**Fields** | Pointer to **[]string** | In &#x60;report.needs&#x60;: the fields that rest on it. | [optional] 

## Methods

### NewKbNeed

`func NewKbNeed(ref string, kind string, number string, key string, from string, why string, ) *KbNeed`

NewKbNeed instantiates a new KbNeed object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbNeedWithDefaults

`func NewKbNeedWithDefaults() *KbNeed`

NewKbNeedWithDefaults instantiates a new KbNeed object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetRef

`func (o *KbNeed) GetRef() string`

GetRef returns the Ref field if non-nil, zero value otherwise.

### GetRefOk

`func (o *KbNeed) GetRefOk() (*string, bool)`

GetRefOk returns a tuple with the Ref field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRef

`func (o *KbNeed) SetRef(v string)`

SetRef sets Ref field to given value.


### GetKind

`func (o *KbNeed) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *KbNeed) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *KbNeed) SetKind(v string)`

SetKind sets Kind field to given value.


### GetNumber

`func (o *KbNeed) GetNumber() string`

GetNumber returns the Number field if non-nil, zero value otherwise.

### GetNumberOk

`func (o *KbNeed) GetNumberOk() (*string, bool)`

GetNumberOk returns a tuple with the Number field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNumber

`func (o *KbNeed) SetNumber(v string)`

SetNumber sets Number field to given value.


### GetKey

`func (o *KbNeed) GetKey() string`

GetKey returns the Key field if non-nil, zero value otherwise.

### GetKeyOk

`func (o *KbNeed) GetKeyOk() (*string, bool)`

GetKeyOk returns a tuple with the Key field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKey

`func (o *KbNeed) SetKey(v string)`

SetKey sets Key field to given value.


### GetDocument

`func (o *KbNeed) GetDocument() bool`

GetDocument returns the Document field if non-nil, zero value otherwise.

### GetDocumentOk

`func (o *KbNeed) GetDocumentOk() (*bool, bool)`

GetDocumentOk returns a tuple with the Document field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocument

`func (o *KbNeed) SetDocument(v bool)`

SetDocument sets Document field to given value.

### HasDocument

`func (o *KbNeed) HasDocument() bool`

HasDocument returns a boolean if a field has been set.

### GetFrom

`func (o *KbNeed) GetFrom() string`

GetFrom returns the From field if non-nil, zero value otherwise.

### GetFromOk

`func (o *KbNeed) GetFromOk() (*string, bool)`

GetFromOk returns a tuple with the From field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFrom

`func (o *KbNeed) SetFrom(v string)`

SetFrom sets From field to given value.


### GetWhy

`func (o *KbNeed) GetWhy() string`

GetWhy returns the Why field if non-nil, zero value otherwise.

### GetWhyOk

`func (o *KbNeed) GetWhyOk() (*string, bool)`

GetWhyOk returns a tuple with the Why field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhy

`func (o *KbNeed) SetWhy(v string)`

SetWhy sets Why field to given value.


### GetFields

`func (o *KbNeed) GetFields() []string`

GetFields returns the Fields field if non-nil, zero value otherwise.

### GetFieldsOk

`func (o *KbNeed) GetFieldsOk() (*[]string, bool)`

GetFieldsOk returns a tuple with the Fields field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFields

`func (o *KbNeed) SetFields(v []string)`

SetFields sets Fields field to given value.

### HasFields

`func (o *KbNeed) HasFields() bool`

HasFields returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


