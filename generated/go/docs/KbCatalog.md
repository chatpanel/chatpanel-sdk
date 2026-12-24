# KbCatalog

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | Pointer to **string** |  | [optional] 
**Version** | Pointer to **string** |  | [optional] 
**Title** | Pointer to **string** |  | [optional] 
**Guide** | Pointer to **string** | How to read these documents, told to the model with every field. | [optional] 
**Groups** | Pointer to [**[]KbCatalogGroup**](KbCatalogGroup.md) |  | [optional] 
**Fields** | Pointer to [**[]KbCatalogField**](KbCatalogField.md) |  | [optional] 

## Methods

### NewKbCatalog

`func NewKbCatalog() *KbCatalog`

NewKbCatalog instantiates a new KbCatalog object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbCatalogWithDefaults

`func NewKbCatalogWithDefaults() *KbCatalog`

NewKbCatalogWithDefaults instantiates a new KbCatalog object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbCatalog) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbCatalog) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbCatalog) SetId(v string)`

SetId sets Id field to given value.

### HasId

`func (o *KbCatalog) HasId() bool`

HasId returns a boolean if a field has been set.

### GetVersion

`func (o *KbCatalog) GetVersion() string`

GetVersion returns the Version field if non-nil, zero value otherwise.

### GetVersionOk

`func (o *KbCatalog) GetVersionOk() (*string, bool)`

GetVersionOk returns a tuple with the Version field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVersion

`func (o *KbCatalog) SetVersion(v string)`

SetVersion sets Version field to given value.

### HasVersion

`func (o *KbCatalog) HasVersion() bool`

HasVersion returns a boolean if a field has been set.

### GetTitle

`func (o *KbCatalog) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbCatalog) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbCatalog) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbCatalog) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetGuide

`func (o *KbCatalog) GetGuide() string`

GetGuide returns the Guide field if non-nil, zero value otherwise.

### GetGuideOk

`func (o *KbCatalog) GetGuideOk() (*string, bool)`

GetGuideOk returns a tuple with the Guide field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGuide

`func (o *KbCatalog) SetGuide(v string)`

SetGuide sets Guide field to given value.

### HasGuide

`func (o *KbCatalog) HasGuide() bool`

HasGuide returns a boolean if a field has been set.

### GetGroups

`func (o *KbCatalog) GetGroups() []KbCatalogGroup`

GetGroups returns the Groups field if non-nil, zero value otherwise.

### GetGroupsOk

`func (o *KbCatalog) GetGroupsOk() (*[]KbCatalogGroup, bool)`

GetGroupsOk returns a tuple with the Groups field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGroups

`func (o *KbCatalog) SetGroups(v []KbCatalogGroup)`

SetGroups sets Groups field to given value.

### HasGroups

`func (o *KbCatalog) HasGroups() bool`

HasGroups returns a boolean if a field has been set.

### GetFields

`func (o *KbCatalog) GetFields() []KbCatalogField`

GetFields returns the Fields field if non-nil, zero value otherwise.

### GetFieldsOk

`func (o *KbCatalog) GetFieldsOk() (*[]KbCatalogField, bool)`

GetFieldsOk returns a tuple with the Fields field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFields

`func (o *KbCatalog) SetFields(v []KbCatalogField)`

SetFields sets Fields field to given value.

### HasFields

`func (o *KbCatalog) HasFields() bool`

HasFields returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


