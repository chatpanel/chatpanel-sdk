# SettingsImportResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Sections** | Pointer to **[]string** | The shared sections restored. | [optional] 
**Applied** | Pointer to **[]string** | The gateway config sections restored. | [optional] 
**Redo** | Pointer to [**[]RestoreItem**](RestoreItem.md) |  | [optional] 

## Methods

### NewSettingsImportResult

`func NewSettingsImportResult(ok bool, ) *SettingsImportResult`

NewSettingsImportResult instantiates a new SettingsImportResult object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSettingsImportResultWithDefaults

`func NewSettingsImportResultWithDefaults() *SettingsImportResult`

NewSettingsImportResultWithDefaults instantiates a new SettingsImportResult object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *SettingsImportResult) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *SettingsImportResult) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *SettingsImportResult) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetSections

`func (o *SettingsImportResult) GetSections() []string`

GetSections returns the Sections field if non-nil, zero value otherwise.

### GetSectionsOk

`func (o *SettingsImportResult) GetSectionsOk() (*[]string, bool)`

GetSectionsOk returns a tuple with the Sections field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSections

`func (o *SettingsImportResult) SetSections(v []string)`

SetSections sets Sections field to given value.

### HasSections

`func (o *SettingsImportResult) HasSections() bool`

HasSections returns a boolean if a field has been set.

### GetApplied

`func (o *SettingsImportResult) GetApplied() []string`

GetApplied returns the Applied field if non-nil, zero value otherwise.

### GetAppliedOk

`func (o *SettingsImportResult) GetAppliedOk() (*[]string, bool)`

GetAppliedOk returns a tuple with the Applied field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApplied

`func (o *SettingsImportResult) SetApplied(v []string)`

SetApplied sets Applied field to given value.

### HasApplied

`func (o *SettingsImportResult) HasApplied() bool`

HasApplied returns a boolean if a field has been set.

### GetRedo

`func (o *SettingsImportResult) GetRedo() []RestoreItem`

GetRedo returns the Redo field if non-nil, zero value otherwise.

### GetRedoOk

`func (o *SettingsImportResult) GetRedoOk() (*[]RestoreItem, bool)`

GetRedoOk returns a tuple with the Redo field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRedo

`func (o *SettingsImportResult) SetRedo(v []RestoreItem)`

SetRedo sets Redo field to given value.

### HasRedo

`func (o *SettingsImportResult) HasRedo() bool`

HasRedo returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


