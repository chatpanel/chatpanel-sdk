# SearchTrailAsk

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The engine or provider asked — &#x60;searxng&#x60;, &#x60;serp&#x60;, &#x60;duckduckgo&#x60;, &#x60;startpage&#x60;, &#x60;bing&#x60;, &#x60;api:&lt;id&gt;&#x60;. | 
**Outcome** | **string** | &#x60;answered&#x60; · &#x60;empty&#x60; (answered, found nothing) · &#x60;refused&#x60; (a refusing status, a timeout or no answer at all) · &#x60;cancelled&#x60; (a fan-out had its answer first; since gateway 0.233.0). | 
**Reason** | Pointer to **string** | Why it refused: &#x60;rate-limit&#x60; · &#x60;quota&#x60; · &#x60;key&#x60; · &#x60;challenge&#x60; (a bot check) · &#x60;js-only&#x60; · &#x60;blocked&#x60; · &#x60;timeout&#x60; · &#x60;network&#x60; · &#x60;server&#x60; · &#x60;paced&#x60; (held back at its own cap). Since gateway 0.233.0. | [optional] 
**Via** | Pointer to **string** | &#x60;browser&#x60; when the results page was read in a browser. | [optional] 
**Ms** | Pointer to **float32** |  | [optional] 
**Found** | Pointer to **int32** | How many results it returned. | [optional] 
**Status** | Pointer to **int32** | The HTTP status of a refusal (429, 403, …), when there was one. | [optional] 
**TimedOut** | Pointer to **bool** | It did not answer within its share of the budget. | [optional] 
**Network** | Pointer to **bool** | It failed at the network — no status at all. | [optional] 

## Methods

### NewSearchTrailAsk

`func NewSearchTrailAsk(id string, outcome string, ) *SearchTrailAsk`

NewSearchTrailAsk instantiates a new SearchTrailAsk object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSearchTrailAskWithDefaults

`func NewSearchTrailAskWithDefaults() *SearchTrailAsk`

NewSearchTrailAskWithDefaults instantiates a new SearchTrailAsk object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *SearchTrailAsk) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *SearchTrailAsk) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *SearchTrailAsk) SetId(v string)`

SetId sets Id field to given value.


### GetOutcome

`func (o *SearchTrailAsk) GetOutcome() string`

GetOutcome returns the Outcome field if non-nil, zero value otherwise.

### GetOutcomeOk

`func (o *SearchTrailAsk) GetOutcomeOk() (*string, bool)`

GetOutcomeOk returns a tuple with the Outcome field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOutcome

`func (o *SearchTrailAsk) SetOutcome(v string)`

SetOutcome sets Outcome field to given value.


### GetReason

`func (o *SearchTrailAsk) GetReason() string`

GetReason returns the Reason field if non-nil, zero value otherwise.

### GetReasonOk

`func (o *SearchTrailAsk) GetReasonOk() (*string, bool)`

GetReasonOk returns a tuple with the Reason field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReason

`func (o *SearchTrailAsk) SetReason(v string)`

SetReason sets Reason field to given value.

### HasReason

`func (o *SearchTrailAsk) HasReason() bool`

HasReason returns a boolean if a field has been set.

### GetVia

`func (o *SearchTrailAsk) GetVia() string`

GetVia returns the Via field if non-nil, zero value otherwise.

### GetViaOk

`func (o *SearchTrailAsk) GetViaOk() (*string, bool)`

GetViaOk returns a tuple with the Via field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVia

`func (o *SearchTrailAsk) SetVia(v string)`

SetVia sets Via field to given value.

### HasVia

`func (o *SearchTrailAsk) HasVia() bool`

HasVia returns a boolean if a field has been set.

### GetMs

`func (o *SearchTrailAsk) GetMs() float32`

GetMs returns the Ms field if non-nil, zero value otherwise.

### GetMsOk

`func (o *SearchTrailAsk) GetMsOk() (*float32, bool)`

GetMsOk returns a tuple with the Ms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMs

`func (o *SearchTrailAsk) SetMs(v float32)`

SetMs sets Ms field to given value.

### HasMs

`func (o *SearchTrailAsk) HasMs() bool`

HasMs returns a boolean if a field has been set.

### GetFound

`func (o *SearchTrailAsk) GetFound() int32`

GetFound returns the Found field if non-nil, zero value otherwise.

### GetFoundOk

`func (o *SearchTrailAsk) GetFoundOk() (*int32, bool)`

GetFoundOk returns a tuple with the Found field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFound

`func (o *SearchTrailAsk) SetFound(v int32)`

SetFound sets Found field to given value.

### HasFound

`func (o *SearchTrailAsk) HasFound() bool`

HasFound returns a boolean if a field has been set.

### GetStatus

`func (o *SearchTrailAsk) GetStatus() int32`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *SearchTrailAsk) GetStatusOk() (*int32, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *SearchTrailAsk) SetStatus(v int32)`

SetStatus sets Status field to given value.

### HasStatus

`func (o *SearchTrailAsk) HasStatus() bool`

HasStatus returns a boolean if a field has been set.

### GetTimedOut

`func (o *SearchTrailAsk) GetTimedOut() bool`

GetTimedOut returns the TimedOut field if non-nil, zero value otherwise.

### GetTimedOutOk

`func (o *SearchTrailAsk) GetTimedOutOk() (*bool, bool)`

GetTimedOutOk returns a tuple with the TimedOut field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTimedOut

`func (o *SearchTrailAsk) SetTimedOut(v bool)`

SetTimedOut sets TimedOut field to given value.

### HasTimedOut

`func (o *SearchTrailAsk) HasTimedOut() bool`

HasTimedOut returns a boolean if a field has been set.

### GetNetwork

`func (o *SearchTrailAsk) GetNetwork() bool`

GetNetwork returns the Network field if non-nil, zero value otherwise.

### GetNetworkOk

`func (o *SearchTrailAsk) GetNetworkOk() (*bool, bool)`

GetNetworkOk returns a tuple with the Network field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNetwork

`func (o *SearchTrailAsk) SetNetwork(v bool)`

SetNetwork sets Network field to given value.

### HasNetwork

`func (o *SearchTrailAsk) HasNetwork() bool`

HasNetwork returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


