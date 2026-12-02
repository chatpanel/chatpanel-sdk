# KbCardTeam

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Revision** | Pointer to **int32** |  | [optional] 
**BuiltAt** | Pointer to **int64** |  | [optional] 
**BuiltBy** | Pointer to **string** |  | [optional] 
**Where** | Pointer to **map[string]interface{}** | The store, its region, the bucket and prefix — never a key. | [optional] 
**Freshness** | Pointer to [**KbCardTeamFreshness**](KbCardTeamFreshness.md) |  | [optional] 

## Methods

### NewKbCardTeam

`func NewKbCardTeam() *KbCardTeam`

NewKbCardTeam instantiates a new KbCardTeam object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbCardTeamWithDefaults

`func NewKbCardTeamWithDefaults() *KbCardTeam`

NewKbCardTeamWithDefaults instantiates a new KbCardTeam object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetRevision

`func (o *KbCardTeam) GetRevision() int32`

GetRevision returns the Revision field if non-nil, zero value otherwise.

### GetRevisionOk

`func (o *KbCardTeam) GetRevisionOk() (*int32, bool)`

GetRevisionOk returns a tuple with the Revision field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRevision

`func (o *KbCardTeam) SetRevision(v int32)`

SetRevision sets Revision field to given value.

### HasRevision

`func (o *KbCardTeam) HasRevision() bool`

HasRevision returns a boolean if a field has been set.

### GetBuiltAt

`func (o *KbCardTeam) GetBuiltAt() int64`

GetBuiltAt returns the BuiltAt field if non-nil, zero value otherwise.

### GetBuiltAtOk

`func (o *KbCardTeam) GetBuiltAtOk() (*int64, bool)`

GetBuiltAtOk returns a tuple with the BuiltAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBuiltAt

`func (o *KbCardTeam) SetBuiltAt(v int64)`

SetBuiltAt sets BuiltAt field to given value.

### HasBuiltAt

`func (o *KbCardTeam) HasBuiltAt() bool`

HasBuiltAt returns a boolean if a field has been set.

### GetBuiltBy

`func (o *KbCardTeam) GetBuiltBy() string`

GetBuiltBy returns the BuiltBy field if non-nil, zero value otherwise.

### GetBuiltByOk

`func (o *KbCardTeam) GetBuiltByOk() (*string, bool)`

GetBuiltByOk returns a tuple with the BuiltBy field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBuiltBy

`func (o *KbCardTeam) SetBuiltBy(v string)`

SetBuiltBy sets BuiltBy field to given value.

### HasBuiltBy

`func (o *KbCardTeam) HasBuiltBy() bool`

HasBuiltBy returns a boolean if a field has been set.

### GetWhere

`func (o *KbCardTeam) GetWhere() map[string]interface{}`

GetWhere returns the Where field if non-nil, zero value otherwise.

### GetWhereOk

`func (o *KbCardTeam) GetWhereOk() (*map[string]interface{}, bool)`

GetWhereOk returns a tuple with the Where field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhere

`func (o *KbCardTeam) SetWhere(v map[string]interface{})`

SetWhere sets Where field to given value.

### HasWhere

`func (o *KbCardTeam) HasWhere() bool`

HasWhere returns a boolean if a field has been set.

### GetFreshness

`func (o *KbCardTeam) GetFreshness() KbCardTeamFreshness`

GetFreshness returns the Freshness field if non-nil, zero value otherwise.

### GetFreshnessOk

`func (o *KbCardTeam) GetFreshnessOk() (*KbCardTeamFreshness, bool)`

GetFreshnessOk returns a tuple with the Freshness field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFreshness

`func (o *KbCardTeam) SetFreshness(v KbCardTeamFreshness)`

SetFreshness sets Freshness field to given value.

### HasFreshness

`func (o *KbCardTeam) HasFreshness() bool`

HasFreshness returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


