# RuntimePluginsEnginesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Label** | **string** |  | 
**Kind** | **string** | local | remote for a manifest; local | container for a built-in. | 
**Builtin** | Pointer to **bool** |  | [optional] 
**Source** | Pointer to **string** | shipped | own | [optional] 
**Provides** | Pointer to **[]string** |  | [optional] 

## Methods

### NewRuntimePluginsEnginesInner

`func NewRuntimePluginsEnginesInner(id string, label string, kind string, ) *RuntimePluginsEnginesInner`

NewRuntimePluginsEnginesInner instantiates a new RuntimePluginsEnginesInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRuntimePluginsEnginesInnerWithDefaults

`func NewRuntimePluginsEnginesInnerWithDefaults() *RuntimePluginsEnginesInner`

NewRuntimePluginsEnginesInnerWithDefaults instantiates a new RuntimePluginsEnginesInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *RuntimePluginsEnginesInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *RuntimePluginsEnginesInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *RuntimePluginsEnginesInner) SetId(v string)`

SetId sets Id field to given value.


### GetLabel

`func (o *RuntimePluginsEnginesInner) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *RuntimePluginsEnginesInner) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *RuntimePluginsEnginesInner) SetLabel(v string)`

SetLabel sets Label field to given value.


### GetKind

`func (o *RuntimePluginsEnginesInner) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *RuntimePluginsEnginesInner) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *RuntimePluginsEnginesInner) SetKind(v string)`

SetKind sets Kind field to given value.


### GetBuiltin

`func (o *RuntimePluginsEnginesInner) GetBuiltin() bool`

GetBuiltin returns the Builtin field if non-nil, zero value otherwise.

### GetBuiltinOk

`func (o *RuntimePluginsEnginesInner) GetBuiltinOk() (*bool, bool)`

GetBuiltinOk returns a tuple with the Builtin field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBuiltin

`func (o *RuntimePluginsEnginesInner) SetBuiltin(v bool)`

SetBuiltin sets Builtin field to given value.

### HasBuiltin

`func (o *RuntimePluginsEnginesInner) HasBuiltin() bool`

HasBuiltin returns a boolean if a field has been set.

### GetSource

`func (o *RuntimePluginsEnginesInner) GetSource() string`

GetSource returns the Source field if non-nil, zero value otherwise.

### GetSourceOk

`func (o *RuntimePluginsEnginesInner) GetSourceOk() (*string, bool)`

GetSourceOk returns a tuple with the Source field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSource

`func (o *RuntimePluginsEnginesInner) SetSource(v string)`

SetSource sets Source field to given value.

### HasSource

`func (o *RuntimePluginsEnginesInner) HasSource() bool`

HasSource returns a boolean if a field has been set.

### GetProvides

`func (o *RuntimePluginsEnginesInner) GetProvides() []string`

GetProvides returns the Provides field if non-nil, zero value otherwise.

### GetProvidesOk

`func (o *RuntimePluginsEnginesInner) GetProvidesOk() (*[]string, bool)`

GetProvidesOk returns a tuple with the Provides field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProvides

`func (o *RuntimePluginsEnginesInner) SetProvides(v []string)`

SetProvides sets Provides field to given value.

### HasProvides

`func (o *RuntimePluginsEnginesInner) HasProvides() bool`

HasProvides returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


