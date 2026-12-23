# SearchStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Engines** | [**[]SearchStatusEnginesInner**](SearchStatusEnginesInner.md) |  | 
**Order** | **[]string** | The person&#39;s pins, first to last. | 
**Spread** | Pointer to **bool** |  | [optional] 
**Fanout** | **string** |  | 
**Resting** | Pointer to [**[]SearchTrailResting**](SearchTrailResting.md) |  | [optional] 
**Searxng** | Pointer to **string** | &#x60;off&#x60; · &#x60;unknown&#x60; · &#x60;ready&#x60; · &#x60;down&#x60;. | [optional] 
**Browser** | Pointer to [**SearchStatusBrowser**](SearchStatusBrowser.md) |  | [optional] 

## Methods

### NewSearchStatus

`func NewSearchStatus(engines []SearchStatusEnginesInner, order []string, fanout string, ) *SearchStatus`

NewSearchStatus instantiates a new SearchStatus object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSearchStatusWithDefaults

`func NewSearchStatusWithDefaults() *SearchStatus`

NewSearchStatusWithDefaults instantiates a new SearchStatus object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetEngines

`func (o *SearchStatus) GetEngines() []SearchStatusEnginesInner`

GetEngines returns the Engines field if non-nil, zero value otherwise.

### GetEnginesOk

`func (o *SearchStatus) GetEnginesOk() (*[]SearchStatusEnginesInner, bool)`

GetEnginesOk returns a tuple with the Engines field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEngines

`func (o *SearchStatus) SetEngines(v []SearchStatusEnginesInner)`

SetEngines sets Engines field to given value.


### GetOrder

`func (o *SearchStatus) GetOrder() []string`

GetOrder returns the Order field if non-nil, zero value otherwise.

### GetOrderOk

`func (o *SearchStatus) GetOrderOk() (*[]string, bool)`

GetOrderOk returns a tuple with the Order field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOrder

`func (o *SearchStatus) SetOrder(v []string)`

SetOrder sets Order field to given value.


### GetSpread

`func (o *SearchStatus) GetSpread() bool`

GetSpread returns the Spread field if non-nil, zero value otherwise.

### GetSpreadOk

`func (o *SearchStatus) GetSpreadOk() (*bool, bool)`

GetSpreadOk returns a tuple with the Spread field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSpread

`func (o *SearchStatus) SetSpread(v bool)`

SetSpread sets Spread field to given value.

### HasSpread

`func (o *SearchStatus) HasSpread() bool`

HasSpread returns a boolean if a field has been set.

### GetFanout

`func (o *SearchStatus) GetFanout() string`

GetFanout returns the Fanout field if non-nil, zero value otherwise.

### GetFanoutOk

`func (o *SearchStatus) GetFanoutOk() (*string, bool)`

GetFanoutOk returns a tuple with the Fanout field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFanout

`func (o *SearchStatus) SetFanout(v string)`

SetFanout sets Fanout field to given value.


### GetResting

`func (o *SearchStatus) GetResting() []SearchTrailResting`

GetResting returns the Resting field if non-nil, zero value otherwise.

### GetRestingOk

`func (o *SearchStatus) GetRestingOk() (*[]SearchTrailResting, bool)`

GetRestingOk returns a tuple with the Resting field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetResting

`func (o *SearchStatus) SetResting(v []SearchTrailResting)`

SetResting sets Resting field to given value.

### HasResting

`func (o *SearchStatus) HasResting() bool`

HasResting returns a boolean if a field has been set.

### GetSearxng

`func (o *SearchStatus) GetSearxng() string`

GetSearxng returns the Searxng field if non-nil, zero value otherwise.

### GetSearxngOk

`func (o *SearchStatus) GetSearxngOk() (*string, bool)`

GetSearxngOk returns a tuple with the Searxng field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSearxng

`func (o *SearchStatus) SetSearxng(v string)`

SetSearxng sets Searxng field to given value.

### HasSearxng

`func (o *SearchStatus) HasSearxng() bool`

HasSearxng returns a boolean if a field has been set.

### GetBrowser

`func (o *SearchStatus) GetBrowser() SearchStatusBrowser`

GetBrowser returns the Browser field if non-nil, zero value otherwise.

### GetBrowserOk

`func (o *SearchStatus) GetBrowserOk() (*SearchStatusBrowser, bool)`

GetBrowserOk returns a tuple with the Browser field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBrowser

`func (o *SearchStatus) SetBrowser(v SearchStatusBrowser)`

SetBrowser sets Browser field to given value.

### HasBrowser

`func (o *SearchStatus) HasBrowser() bool`

HasBrowser returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


