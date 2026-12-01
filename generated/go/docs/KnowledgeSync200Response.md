# KnowledgeSync200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Folder** | **string** | The folder as resolved (its real path). | 
**Added** | **[]map[string]*interface{}** | Files read for the first time: { id, title, pages, chunks, path }. | 
**Changed** | **[]map[string]interface{}** | Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }. | 
**Removed** | **[]string** | Files gone from the folder | 
**Same** | **int32** | Files unchanged — not opened. | 
**Skipped** | Pointer to **[]map[string]interface{}** | Files left out and why: { path, why }. | [optional] 
**Embedded** | Pointer to **int32** |  | [optional] 
**Made** | Pointer to **bool** | True when this sync made the base. | [optional] 
**Kb** | **map[string]interface{}** | The base&#39;s status after the sync. | 
**Ms** | Pointer to **int32** |  | [optional] 

## Methods

### NewKnowledgeSync200Response

`func NewKnowledgeSync200Response(folder string, added []map[string]*interface{}, changed []map[string]interface{}, removed []string, same int32, kb map[string]*interface{}, ) *KnowledgeSync200Response`

NewKnowledgeSync200Response instantiates a new KnowledgeSync200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKnowledgeSync200ResponseWithDefaults

`func NewKnowledgeSync200ResponseWithDefaults() *KnowledgeSync200Response`

NewKnowledgeSync200ResponseWithDefaults instantiates a new KnowledgeSync200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetFolder

`func (o *KnowledgeSync200Response) GetFolder() string`

GetFolder returns the Folder field if non-nil, zero value otherwise.

### GetFolderOk

`func (o *KnowledgeSync200Response) GetFolderOk() (*string, bool)`

GetFolderOk returns a tuple with the Folder field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFolder

`func (o *KnowledgeSync200Response) SetFolder(v string)`

SetFolder sets Folder field to given value.


### GetAdded

`func (o *KnowledgeSync200Response) GetAdded() []map[string]*interface{}`

GetAdded returns the Added field if non-nil, zero value otherwise.

### GetAddedOk

`func (o *KnowledgeSync200Response) GetAddedOk() (*[]map[string]*interface{}, bool)`

GetAddedOk returns a tuple with the Added field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAdded

`func (o *KnowledgeSync200Response) SetAdded(v []map[string]*interface{})`

SetAdded sets Added field to given value.


### GetChanged

`func (o *KnowledgeSync200Response) GetChanged() []map[string]interface{}`

GetChanged returns the Changed field if non-nil, zero value otherwise.

### GetChangedOk

`func (o *KnowledgeSync200Response) GetChangedOk() (*[]map[string]interface{}, bool)`

GetChangedOk returns a tuple with the Changed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChanged

`func (o *KnowledgeSync200Response) SetChanged(v []map[string]interface{})`

SetChanged sets Changed field to given value.


### GetRemoved

`func (o *KnowledgeSync200Response) GetRemoved() []string`

GetRemoved returns the Removed field if non-nil, zero value otherwise.

### GetRemovedOk

`func (o *KnowledgeSync200Response) GetRemovedOk() (*[]string, bool)`

GetRemovedOk returns a tuple with the Removed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRemoved

`func (o *KnowledgeSync200Response) SetRemoved(v []string)`

SetRemoved sets Removed field to given value.


### GetSame

`func (o *KnowledgeSync200Response) GetSame() int32`

GetSame returns the Same field if non-nil, zero value otherwise.

### GetSameOk

`func (o *KnowledgeSync200Response) GetSameOk() (*int32, bool)`

GetSameOk returns a tuple with the Same field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSame

`func (o *KnowledgeSync200Response) SetSame(v int32)`

SetSame sets Same field to given value.


### GetSkipped

`func (o *KnowledgeSync200Response) GetSkipped() []map[string]interface{}`

GetSkipped returns the Skipped field if non-nil, zero value otherwise.

### GetSkippedOk

`func (o *KnowledgeSync200Response) GetSkippedOk() (*[]map[string]interface{}, bool)`

GetSkippedOk returns a tuple with the Skipped field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSkipped

`func (o *KnowledgeSync200Response) SetSkipped(v []map[string]interface{})`

SetSkipped sets Skipped field to given value.

### HasSkipped

`func (o *KnowledgeSync200Response) HasSkipped() bool`

HasSkipped returns a boolean if a field has been set.

### GetEmbedded

`func (o *KnowledgeSync200Response) GetEmbedded() int32`

GetEmbedded returns the Embedded field if non-nil, zero value otherwise.

### GetEmbeddedOk

`func (o *KnowledgeSync200Response) GetEmbeddedOk() (*int32, bool)`

GetEmbeddedOk returns a tuple with the Embedded field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEmbedded

`func (o *KnowledgeSync200Response) SetEmbedded(v int32)`

SetEmbedded sets Embedded field to given value.

### HasEmbedded

`func (o *KnowledgeSync200Response) HasEmbedded() bool`

HasEmbedded returns a boolean if a field has been set.

### GetMade

`func (o *KnowledgeSync200Response) GetMade() bool`

GetMade returns the Made field if non-nil, zero value otherwise.

### GetMadeOk

`func (o *KnowledgeSync200Response) GetMadeOk() (*bool, bool)`

GetMadeOk returns a tuple with the Made field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMade

`func (o *KnowledgeSync200Response) SetMade(v bool)`

SetMade sets Made field to given value.

### HasMade

`func (o *KnowledgeSync200Response) HasMade() bool`

HasMade returns a boolean if a field has been set.

### GetKb

`func (o *KnowledgeSync200Response) GetKb() map[string]*interface{}`

GetKb returns the Kb field if non-nil, zero value otherwise.

### GetKbOk

`func (o *KnowledgeSync200Response) GetKbOk() (*map[string]*interface{}, bool)`

GetKbOk returns a tuple with the Kb field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKb

`func (o *KnowledgeSync200Response) SetKb(v map[string]*interface{})`

SetKb sets Kb field to given value.


### GetMs

`func (o *KnowledgeSync200Response) GetMs() int32`

GetMs returns the Ms field if non-nil, zero value otherwise.

### GetMsOk

`func (o *KnowledgeSync200Response) GetMsOk() (*int32, bool)`

GetMsOk returns a tuple with the Ms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMs

`func (o *KnowledgeSync200Response) SetMs(v int32)`

SetMs sets Ms field to given value.

### HasMs

`func (o *KnowledgeSync200Response) HasMs() bool`

HasMs returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


