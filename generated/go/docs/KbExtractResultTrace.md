# KbExtractResultTrace

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Queries** | Pointer to **[]string** |  | [optional] 
**Read** | Pointer to **[]string** |  | [optional] 
**Rounds** | Pointer to **int32** |  | [optional] 
**Seeks** | Pointer to **[]map[string]interface{}** | Each time it was looked for elsewhere: &#x60;{ searches, around, fresh }&#x60; — leads asked for, and passages not read before that they brought. | [optional] 
**Follows** | Pointer to **[]map[string]interface{}** | Each place it was sent to: &#x60;{ ref, from, state, passages }&#x60; - &#x60;opened&#x60;, &#x60;read&#x60; already, &#x60;empty&#x60;, &#x60;missing&#x60;. | [optional] 
**Calls** | Pointer to **int32** |  | [optional] 
**SearchMs** | Pointer to **float32** |  | [optional] 
**ModelMs** | Pointer to **float32** |  | [optional] 
**Lost** | Pointer to **string** |  | [optional] 

## Methods

### NewKbExtractResultTrace

`func NewKbExtractResultTrace() *KbExtractResultTrace`

NewKbExtractResultTrace instantiates a new KbExtractResultTrace object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractResultTraceWithDefaults

`func NewKbExtractResultTraceWithDefaults() *KbExtractResultTrace`

NewKbExtractResultTraceWithDefaults instantiates a new KbExtractResultTrace object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetQueries

`func (o *KbExtractResultTrace) GetQueries() []string`

GetQueries returns the Queries field if non-nil, zero value otherwise.

### GetQueriesOk

`func (o *KbExtractResultTrace) GetQueriesOk() (*[]string, bool)`

GetQueriesOk returns a tuple with the Queries field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQueries

`func (o *KbExtractResultTrace) SetQueries(v []string)`

SetQueries sets Queries field to given value.

### HasQueries

`func (o *KbExtractResultTrace) HasQueries() bool`

HasQueries returns a boolean if a field has been set.

### GetRead

`func (o *KbExtractResultTrace) GetRead() []string`

GetRead returns the Read field if non-nil, zero value otherwise.

### GetReadOk

`func (o *KbExtractResultTrace) GetReadOk() (*[]string, bool)`

GetReadOk returns a tuple with the Read field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRead

`func (o *KbExtractResultTrace) SetRead(v []string)`

SetRead sets Read field to given value.

### HasRead

`func (o *KbExtractResultTrace) HasRead() bool`

HasRead returns a boolean if a field has been set.

### GetRounds

`func (o *KbExtractResultTrace) GetRounds() int32`

GetRounds returns the Rounds field if non-nil, zero value otherwise.

### GetRoundsOk

`func (o *KbExtractResultTrace) GetRoundsOk() (*int32, bool)`

GetRoundsOk returns a tuple with the Rounds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRounds

`func (o *KbExtractResultTrace) SetRounds(v int32)`

SetRounds sets Rounds field to given value.

### HasRounds

`func (o *KbExtractResultTrace) HasRounds() bool`

HasRounds returns a boolean if a field has been set.

### GetSeeks

`func (o *KbExtractResultTrace) GetSeeks() []map[string]interface{}`

GetSeeks returns the Seeks field if non-nil, zero value otherwise.

### GetSeeksOk

`func (o *KbExtractResultTrace) GetSeeksOk() (*[]map[string]interface{}, bool)`

GetSeeksOk returns a tuple with the Seeks field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSeeks

`func (o *KbExtractResultTrace) SetSeeks(v []map[string]interface{})`

SetSeeks sets Seeks field to given value.

### HasSeeks

`func (o *KbExtractResultTrace) HasSeeks() bool`

HasSeeks returns a boolean if a field has been set.

### GetFollows

`func (o *KbExtractResultTrace) GetFollows() []map[string]interface{}`

GetFollows returns the Follows field if non-nil, zero value otherwise.

### GetFollowsOk

`func (o *KbExtractResultTrace) GetFollowsOk() (*[]map[string]interface{}, bool)`

GetFollowsOk returns a tuple with the Follows field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFollows

`func (o *KbExtractResultTrace) SetFollows(v []map[string]interface{})`

SetFollows sets Follows field to given value.

### HasFollows

`func (o *KbExtractResultTrace) HasFollows() bool`

HasFollows returns a boolean if a field has been set.

### GetCalls

`func (o *KbExtractResultTrace) GetCalls() int32`

GetCalls returns the Calls field if non-nil, zero value otherwise.

### GetCallsOk

`func (o *KbExtractResultTrace) GetCallsOk() (*int32, bool)`

GetCallsOk returns a tuple with the Calls field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCalls

`func (o *KbExtractResultTrace) SetCalls(v int32)`

SetCalls sets Calls field to given value.

### HasCalls

`func (o *KbExtractResultTrace) HasCalls() bool`

HasCalls returns a boolean if a field has been set.

### GetSearchMs

`func (o *KbExtractResultTrace) GetSearchMs() float32`

GetSearchMs returns the SearchMs field if non-nil, zero value otherwise.

### GetSearchMsOk

`func (o *KbExtractResultTrace) GetSearchMsOk() (*float32, bool)`

GetSearchMsOk returns a tuple with the SearchMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSearchMs

`func (o *KbExtractResultTrace) SetSearchMs(v float32)`

SetSearchMs sets SearchMs field to given value.

### HasSearchMs

`func (o *KbExtractResultTrace) HasSearchMs() bool`

HasSearchMs returns a boolean if a field has been set.

### GetModelMs

`func (o *KbExtractResultTrace) GetModelMs() float32`

GetModelMs returns the ModelMs field if non-nil, zero value otherwise.

### GetModelMsOk

`func (o *KbExtractResultTrace) GetModelMsOk() (*float32, bool)`

GetModelMsOk returns a tuple with the ModelMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModelMs

`func (o *KbExtractResultTrace) SetModelMs(v float32)`

SetModelMs sets ModelMs field to given value.

### HasModelMs

`func (o *KbExtractResultTrace) HasModelMs() bool`

HasModelMs returns a boolean if a field has been set.

### GetLost

`func (o *KbExtractResultTrace) GetLost() string`

GetLost returns the Lost field if non-nil, zero value otherwise.

### GetLostOk

`func (o *KbExtractResultTrace) GetLostOk() (*string, bool)`

GetLostOk returns a tuple with the Lost field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLost

`func (o *KbExtractResultTrace) SetLost(v string)`

SetLost sets Lost field to given value.

### HasLost

`func (o *KbExtractResultTrace) HasLost() bool`

HasLost returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


