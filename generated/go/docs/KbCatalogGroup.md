# KbCatalogGroup

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | Pointer to **string** |  | [optional] 
**Role** | Pointer to **string** | Who reads these fields. | [optional] 
**RoleTitle** | Pointer to **string** |  | [optional] 
**Guide** | Pointer to **string** | How to read this group&#39;s fields. | [optional] 

## Methods

### NewKbCatalogGroup

`func NewKbCatalogGroup(id string, ) *KbCatalogGroup`

NewKbCatalogGroup instantiates a new KbCatalogGroup object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbCatalogGroupWithDefaults

`func NewKbCatalogGroupWithDefaults() *KbCatalogGroup`

NewKbCatalogGroupWithDefaults instantiates a new KbCatalogGroup object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbCatalogGroup) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbCatalogGroup) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbCatalogGroup) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *KbCatalogGroup) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbCatalogGroup) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbCatalogGroup) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbCatalogGroup) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetRole

`func (o *KbCatalogGroup) GetRole() string`

GetRole returns the Role field if non-nil, zero value otherwise.

### GetRoleOk

`func (o *KbCatalogGroup) GetRoleOk() (*string, bool)`

GetRoleOk returns a tuple with the Role field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRole

`func (o *KbCatalogGroup) SetRole(v string)`

SetRole sets Role field to given value.

### HasRole

`func (o *KbCatalogGroup) HasRole() bool`

HasRole returns a boolean if a field has been set.

### GetRoleTitle

`func (o *KbCatalogGroup) GetRoleTitle() string`

GetRoleTitle returns the RoleTitle field if non-nil, zero value otherwise.

### GetRoleTitleOk

`func (o *KbCatalogGroup) GetRoleTitleOk() (*string, bool)`

GetRoleTitleOk returns a tuple with the RoleTitle field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRoleTitle

`func (o *KbCatalogGroup) SetRoleTitle(v string)`

SetRoleTitle sets RoleTitle field to given value.

### HasRoleTitle

`func (o *KbCatalogGroup) HasRoleTitle() bool`

HasRoleTitle returns a boolean if a field has been set.

### GetGuide

`func (o *KbCatalogGroup) GetGuide() string`

GetGuide returns the Guide field if non-nil, zero value otherwise.

### GetGuideOk

`func (o *KbCatalogGroup) GetGuideOk() (*string, bool)`

GetGuideOk returns a tuple with the Guide field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGuide

`func (o *KbCatalogGroup) SetGuide(v string)`

SetGuide sets Guide field to given value.

### HasGuide

`func (o *KbCatalogGroup) HasGuide() bool`

HasGuide returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


