# SearchStatusEnginesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | &#x60;searxng&#x60;, a results page (&#x60;bing&#x60;, &#x60;duckduckgo&#x60;…) or &#x60;api:&lt;id&gt;&#x60;. | 
**Name** | **string** |  | 
**Kind** | **string** |  | 
**Enabled** | **bool** |  | 
**Pinned** | **bool** | The person put it here; otherwise its place is Auto (its score). | 
**Score** | Pointer to **float32** |  | [optional] 
**Success** | Pointer to **float32** |  | [optional] 
**Searches** | Pointer to **int32** |  | [optional] 
**Ms** | Pointer to **float32** |  | [optional] 
**LastFailure** | Pointer to **string** |  | [optional] 
**LastFailureAt** | Pointer to **int64** |  | [optional] 
**Windows** | Pointer to [**map[string]SearchStatusEnginesInnerWindowsValue**](SearchStatusEnginesInnerWindowsValue.md) |  | [optional] 
**Allowance** | Pointer to [**SearchStatusEnginesInnerAllowance**](SearchStatusEnginesInnerAllowance.md) |  | [optional] 
**RestingUntil** | Pointer to **int64** |  | [optional] 
**Reason** | Pointer to **string** |  | [optional] 

## Methods

### NewSearchStatusEnginesInner

`func NewSearchStatusEnginesInner(id string, name string, kind string, enabled bool, pinned bool, ) *SearchStatusEnginesInner`

NewSearchStatusEnginesInner instantiates a new SearchStatusEnginesInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSearchStatusEnginesInnerWithDefaults

`func NewSearchStatusEnginesInnerWithDefaults() *SearchStatusEnginesInner`

NewSearchStatusEnginesInnerWithDefaults instantiates a new SearchStatusEnginesInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *SearchStatusEnginesInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *SearchStatusEnginesInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *SearchStatusEnginesInner) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *SearchStatusEnginesInner) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *SearchStatusEnginesInner) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *SearchStatusEnginesInner) SetName(v string)`

SetName sets Name field to given value.


### GetKind

`func (o *SearchStatusEnginesInner) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *SearchStatusEnginesInner) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *SearchStatusEnginesInner) SetKind(v string)`

SetKind sets Kind field to given value.


### GetEnabled

`func (o *SearchStatusEnginesInner) GetEnabled() bool`

GetEnabled returns the Enabled field if non-nil, zero value otherwise.

### GetEnabledOk

`func (o *SearchStatusEnginesInner) GetEnabledOk() (*bool, bool)`

GetEnabledOk returns a tuple with the Enabled field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnabled

`func (o *SearchStatusEnginesInner) SetEnabled(v bool)`

SetEnabled sets Enabled field to given value.


### GetPinned

`func (o *SearchStatusEnginesInner) GetPinned() bool`

GetPinned returns the Pinned field if non-nil, zero value otherwise.

### GetPinnedOk

`func (o *SearchStatusEnginesInner) GetPinnedOk() (*bool, bool)`

GetPinnedOk returns a tuple with the Pinned field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPinned

`func (o *SearchStatusEnginesInner) SetPinned(v bool)`

SetPinned sets Pinned field to given value.


### GetScore

`func (o *SearchStatusEnginesInner) GetScore() float32`

GetScore returns the Score field if non-nil, zero value otherwise.

### GetScoreOk

`func (o *SearchStatusEnginesInner) GetScoreOk() (*float32, bool)`

GetScoreOk returns a tuple with the Score field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScore

`func (o *SearchStatusEnginesInner) SetScore(v float32)`

SetScore sets Score field to given value.

### HasScore

`func (o *SearchStatusEnginesInner) HasScore() bool`

HasScore returns a boolean if a field has been set.

### GetSuccess

`func (o *SearchStatusEnginesInner) GetSuccess() float32`

GetSuccess returns the Success field if non-nil, zero value otherwise.

### GetSuccessOk

`func (o *SearchStatusEnginesInner) GetSuccessOk() (*float32, bool)`

GetSuccessOk returns a tuple with the Success field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSuccess

`func (o *SearchStatusEnginesInner) SetSuccess(v float32)`

SetSuccess sets Success field to given value.

### HasSuccess

`func (o *SearchStatusEnginesInner) HasSuccess() bool`

HasSuccess returns a boolean if a field has been set.

### GetSearches

`func (o *SearchStatusEnginesInner) GetSearches() int32`

GetSearches returns the Searches field if non-nil, zero value otherwise.

### GetSearchesOk

`func (o *SearchStatusEnginesInner) GetSearchesOk() (*int32, bool)`

GetSearchesOk returns a tuple with the Searches field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSearches

`func (o *SearchStatusEnginesInner) SetSearches(v int32)`

SetSearches sets Searches field to given value.

### HasSearches

`func (o *SearchStatusEnginesInner) HasSearches() bool`

HasSearches returns a boolean if a field has been set.

### GetMs

`func (o *SearchStatusEnginesInner) GetMs() float32`

GetMs returns the Ms field if non-nil, zero value otherwise.

### GetMsOk

`func (o *SearchStatusEnginesInner) GetMsOk() (*float32, bool)`

GetMsOk returns a tuple with the Ms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMs

`func (o *SearchStatusEnginesInner) SetMs(v float32)`

SetMs sets Ms field to given value.

### HasMs

`func (o *SearchStatusEnginesInner) HasMs() bool`

HasMs returns a boolean if a field has been set.

### GetLastFailure

`func (o *SearchStatusEnginesInner) GetLastFailure() string`

GetLastFailure returns the LastFailure field if non-nil, zero value otherwise.

### GetLastFailureOk

`func (o *SearchStatusEnginesInner) GetLastFailureOk() (*string, bool)`

GetLastFailureOk returns a tuple with the LastFailure field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastFailure

`func (o *SearchStatusEnginesInner) SetLastFailure(v string)`

SetLastFailure sets LastFailure field to given value.

### HasLastFailure

`func (o *SearchStatusEnginesInner) HasLastFailure() bool`

HasLastFailure returns a boolean if a field has been set.

### GetLastFailureAt

`func (o *SearchStatusEnginesInner) GetLastFailureAt() int64`

GetLastFailureAt returns the LastFailureAt field if non-nil, zero value otherwise.

### GetLastFailureAtOk

`func (o *SearchStatusEnginesInner) GetLastFailureAtOk() (*int64, bool)`

GetLastFailureAtOk returns a tuple with the LastFailureAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastFailureAt

`func (o *SearchStatusEnginesInner) SetLastFailureAt(v int64)`

SetLastFailureAt sets LastFailureAt field to given value.

### HasLastFailureAt

`func (o *SearchStatusEnginesInner) HasLastFailureAt() bool`

HasLastFailureAt returns a boolean if a field has been set.

### GetWindows

`func (o *SearchStatusEnginesInner) GetWindows() map[string]SearchStatusEnginesInnerWindowsValue`

GetWindows returns the Windows field if non-nil, zero value otherwise.

### GetWindowsOk

`func (o *SearchStatusEnginesInner) GetWindowsOk() (*map[string]SearchStatusEnginesInnerWindowsValue, bool)`

GetWindowsOk returns a tuple with the Windows field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWindows

`func (o *SearchStatusEnginesInner) SetWindows(v map[string]SearchStatusEnginesInnerWindowsValue)`

SetWindows sets Windows field to given value.

### HasWindows

`func (o *SearchStatusEnginesInner) HasWindows() bool`

HasWindows returns a boolean if a field has been set.

### GetAllowance

`func (o *SearchStatusEnginesInner) GetAllowance() SearchStatusEnginesInnerAllowance`

GetAllowance returns the Allowance field if non-nil, zero value otherwise.

### GetAllowanceOk

`func (o *SearchStatusEnginesInner) GetAllowanceOk() (*SearchStatusEnginesInnerAllowance, bool)`

GetAllowanceOk returns a tuple with the Allowance field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAllowance

`func (o *SearchStatusEnginesInner) SetAllowance(v SearchStatusEnginesInnerAllowance)`

SetAllowance sets Allowance field to given value.

### HasAllowance

`func (o *SearchStatusEnginesInner) HasAllowance() bool`

HasAllowance returns a boolean if a field has been set.

### GetRestingUntil

`func (o *SearchStatusEnginesInner) GetRestingUntil() int64`

GetRestingUntil returns the RestingUntil field if non-nil, zero value otherwise.

### GetRestingUntilOk

`func (o *SearchStatusEnginesInner) GetRestingUntilOk() (*int64, bool)`

GetRestingUntilOk returns a tuple with the RestingUntil field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRestingUntil

`func (o *SearchStatusEnginesInner) SetRestingUntil(v int64)`

SetRestingUntil sets RestingUntil field to given value.

### HasRestingUntil

`func (o *SearchStatusEnginesInner) HasRestingUntil() bool`

HasRestingUntil returns a boolean if a field has been set.

### GetReason

`func (o *SearchStatusEnginesInner) GetReason() string`

GetReason returns the Reason field if non-nil, zero value otherwise.

### GetReasonOk

`func (o *SearchStatusEnginesInner) GetReasonOk() (*string, bool)`

GetReasonOk returns a tuple with the Reason field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReason

`func (o *SearchStatusEnginesInner) SetReason(v string)`

SetReason sets Reason field to given value.

### HasReason

`func (o *SearchStatusEnginesInner) HasReason() bool`

HasReason returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


