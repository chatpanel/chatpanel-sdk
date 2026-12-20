# KbChangesSchema

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Added** | Pointer to **[]string** |  | [optional] 
**Removed** | Pointer to **[]string** |  | [optional] 
**Changed** | Pointer to [**[]KbChangesSchemaChangedInner**](KbChangesSchemaChangedInner.md) |  | [optional] 
**Same** | Pointer to **[]string** |  | [optional] 

## Methods

### NewKbChangesSchema

`func NewKbChangesSchema() *KbChangesSchema`

NewKbChangesSchema instantiates a new KbChangesSchema object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbChangesSchemaWithDefaults

`func NewKbChangesSchemaWithDefaults() *KbChangesSchema`

NewKbChangesSchemaWithDefaults instantiates a new KbChangesSchema object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetAdded

`func (o *KbChangesSchema) GetAdded() []string`

GetAdded returns the Added field if non-nil, zero value otherwise.

### GetAddedOk

`func (o *KbChangesSchema) GetAddedOk() (*[]string, bool)`

GetAddedOk returns a tuple with the Added field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAdded

`func (o *KbChangesSchema) SetAdded(v []string)`

SetAdded sets Added field to given value.

### HasAdded

`func (o *KbChangesSchema) HasAdded() bool`

HasAdded returns a boolean if a field has been set.

### GetRemoved

`func (o *KbChangesSchema) GetRemoved() []string`

GetRemoved returns the Removed field if non-nil, zero value otherwise.

### GetRemovedOk

`func (o *KbChangesSchema) GetRemovedOk() (*[]string, bool)`

GetRemovedOk returns a tuple with the Removed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRemoved

`func (o *KbChangesSchema) SetRemoved(v []string)`

SetRemoved sets Removed field to given value.

### HasRemoved

`func (o *KbChangesSchema) HasRemoved() bool`

HasRemoved returns a boolean if a field has been set.

### GetChanged

`func (o *KbChangesSchema) GetChanged() []KbChangesSchemaChangedInner`

GetChanged returns the Changed field if non-nil, zero value otherwise.

### GetChangedOk

`func (o *KbChangesSchema) GetChangedOk() (*[]KbChangesSchemaChangedInner, bool)`

GetChangedOk returns a tuple with the Changed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChanged

`func (o *KbChangesSchema) SetChanged(v []KbChangesSchemaChangedInner)`

SetChanged sets Changed field to given value.

### HasChanged

`func (o *KbChangesSchema) HasChanged() bool`

HasChanged returns a boolean if a field has been set.

### GetSame

`func (o *KbChangesSchema) GetSame() []string`

GetSame returns the Same field if non-nil, zero value otherwise.

### GetSameOk

`func (o *KbChangesSchema) GetSameOk() (*[]string, bool)`

GetSameOk returns a tuple with the Same field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSame

`func (o *KbChangesSchema) SetSame(v []string)`

SetSame sets Same field to given value.

### HasSame

`func (o *KbChangesSchema) HasSame() bool`

HasSame returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


