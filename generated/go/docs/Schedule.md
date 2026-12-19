# Schedule

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** |  | 
**At** | Pointer to **int64** |  | [optional] 
**EveryMs** | Pointer to **int32** |  | [optional] 
**Hour** | Pointer to **int32** |  | [optional] 
**Minute** | Pointer to **int32** |  | [optional] 
**Weekday** | Pointer to **int32** |  | [optional] 
**WeekdaysOnly** | Pointer to **bool** |  | [optional] 
**Expr** | Pointer to **string** |  | [optional] 

## Methods

### NewSchedule

`func NewSchedule(kind string, ) *Schedule`

NewSchedule instantiates a new Schedule object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewScheduleWithDefaults

`func NewScheduleWithDefaults() *Schedule`

NewScheduleWithDefaults instantiates a new Schedule object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *Schedule) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *Schedule) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *Schedule) SetKind(v string)`

SetKind sets Kind field to given value.


### GetAt

`func (o *Schedule) GetAt() int64`

GetAt returns the At field if non-nil, zero value otherwise.

### GetAtOk

`func (o *Schedule) GetAtOk() (*int64, bool)`

GetAtOk returns a tuple with the At field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAt

`func (o *Schedule) SetAt(v int64)`

SetAt sets At field to given value.

### HasAt

`func (o *Schedule) HasAt() bool`

HasAt returns a boolean if a field has been set.

### GetEveryMs

`func (o *Schedule) GetEveryMs() int32`

GetEveryMs returns the EveryMs field if non-nil, zero value otherwise.

### GetEveryMsOk

`func (o *Schedule) GetEveryMsOk() (*int32, bool)`

GetEveryMsOk returns a tuple with the EveryMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEveryMs

`func (o *Schedule) SetEveryMs(v int32)`

SetEveryMs sets EveryMs field to given value.

### HasEveryMs

`func (o *Schedule) HasEveryMs() bool`

HasEveryMs returns a boolean if a field has been set.

### GetHour

`func (o *Schedule) GetHour() int32`

GetHour returns the Hour field if non-nil, zero value otherwise.

### GetHourOk

`func (o *Schedule) GetHourOk() (*int32, bool)`

GetHourOk returns a tuple with the Hour field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHour

`func (o *Schedule) SetHour(v int32)`

SetHour sets Hour field to given value.

### HasHour

`func (o *Schedule) HasHour() bool`

HasHour returns a boolean if a field has been set.

### GetMinute

`func (o *Schedule) GetMinute() int32`

GetMinute returns the Minute field if non-nil, zero value otherwise.

### GetMinuteOk

`func (o *Schedule) GetMinuteOk() (*int32, bool)`

GetMinuteOk returns a tuple with the Minute field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMinute

`func (o *Schedule) SetMinute(v int32)`

SetMinute sets Minute field to given value.

### HasMinute

`func (o *Schedule) HasMinute() bool`

HasMinute returns a boolean if a field has been set.

### GetWeekday

`func (o *Schedule) GetWeekday() int32`

GetWeekday returns the Weekday field if non-nil, zero value otherwise.

### GetWeekdayOk

`func (o *Schedule) GetWeekdayOk() (*int32, bool)`

GetWeekdayOk returns a tuple with the Weekday field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWeekday

`func (o *Schedule) SetWeekday(v int32)`

SetWeekday sets Weekday field to given value.

### HasWeekday

`func (o *Schedule) HasWeekday() bool`

HasWeekday returns a boolean if a field has been set.

### GetWeekdaysOnly

`func (o *Schedule) GetWeekdaysOnly() bool`

GetWeekdaysOnly returns the WeekdaysOnly field if non-nil, zero value otherwise.

### GetWeekdaysOnlyOk

`func (o *Schedule) GetWeekdaysOnlyOk() (*bool, bool)`

GetWeekdaysOnlyOk returns a tuple with the WeekdaysOnly field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWeekdaysOnly

`func (o *Schedule) SetWeekdaysOnly(v bool)`

SetWeekdaysOnly sets WeekdaysOnly field to given value.

### HasWeekdaysOnly

`func (o *Schedule) HasWeekdaysOnly() bool`

HasWeekdaysOnly returns a boolean if a field has been set.

### GetExpr

`func (o *Schedule) GetExpr() string`

GetExpr returns the Expr field if non-nil, zero value otherwise.

### GetExprOk

`func (o *Schedule) GetExprOk() (*string, bool)`

GetExprOk returns a tuple with the Expr field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExpr

`func (o *Schedule) SetExpr(v string)`

SetExpr sets Expr field to given value.

### HasExpr

`func (o *Schedule) HasExpr() bool`

HasExpr returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


