# KbDocumentTables

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Read** | **int32** |  | 
**Doubted** | **int32** |  | 
**How** | **map[string]int32** | How many were known by &#x60;ruled&#x60; lines, &#x60;markup&#x60; or &#x60;spacing&#x60;. | 
**See** | Pointer to **[]map[string]interface{}** | The first doubted ones: &#x60;{ page, caption, why }&#x60;. | [optional] 

## Methods

### NewKbDocumentTables

`func NewKbDocumentTables(read int32, doubted int32, how map[string]int32, ) *KbDocumentTables`

NewKbDocumentTables instantiates a new KbDocumentTables object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbDocumentTablesWithDefaults

`func NewKbDocumentTablesWithDefaults() *KbDocumentTables`

NewKbDocumentTablesWithDefaults instantiates a new KbDocumentTables object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetRead

`func (o *KbDocumentTables) GetRead() int32`

GetRead returns the Read field if non-nil, zero value otherwise.

### GetReadOk

`func (o *KbDocumentTables) GetReadOk() (*int32, bool)`

GetReadOk returns a tuple with the Read field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRead

`func (o *KbDocumentTables) SetRead(v int32)`

SetRead sets Read field to given value.


### GetDoubted

`func (o *KbDocumentTables) GetDoubted() int32`

GetDoubted returns the Doubted field if non-nil, zero value otherwise.

### GetDoubtedOk

`func (o *KbDocumentTables) GetDoubtedOk() (*int32, bool)`

GetDoubtedOk returns a tuple with the Doubted field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoubted

`func (o *KbDocumentTables) SetDoubted(v int32)`

SetDoubted sets Doubted field to given value.


### GetHow

`func (o *KbDocumentTables) GetHow() map[string]int32`

GetHow returns the How field if non-nil, zero value otherwise.

### GetHowOk

`func (o *KbDocumentTables) GetHowOk() (*map[string]int32, bool)`

GetHowOk returns a tuple with the How field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHow

`func (o *KbDocumentTables) SetHow(v map[string]int32)`

SetHow sets How field to given value.


### GetSee

`func (o *KbDocumentTables) GetSee() []map[string]interface{}`

GetSee returns the See field if non-nil, zero value otherwise.

### GetSeeOk

`func (o *KbDocumentTables) GetSeeOk() (*[]map[string]interface{}, bool)`

GetSeeOk returns a tuple with the See field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSee

`func (o *KbDocumentTables) SetSee(v []map[string]interface{})`

SetSee sets See field to given value.

### HasSee

`func (o *KbDocumentTables) HasSee() bool`

HasSee returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


