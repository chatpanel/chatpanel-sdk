# WebSearchInquiry

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Queries** | **[]string** | Every query that was asked, in order — the question as written first. | 
**Rounds** | Pointer to **int32** | Rounds of searching and reading. | [optional] 
**Read** | **int32** | Pages opened and read (&#x60;full&#x60;, &#x60;parts&#x60; or &#x60;cut&#x60;). | 
**Hops** | Pointer to **int32** | Pages reached by following one link from an index page. | [optional] 
**Covered** | Pointer to **bool** | Whether what was read carries the question — the model&#39;s verdict when there is one, else the rule&#39;s (the share of the question&#39;s words the pages read carry). | [optional] 
**Verdict** | Pointer to **string** | &#x60;yes&#x60;, &#x60;partly&#x60; or &#x60;no&#x60; when a model on the host judged the pages; empty when none did. The gateway&#39;s own route asks no model (0.245.x): empty. | [optional] 
**Share** | Pointer to **float32** | The share of the question&#39;s words the pages read carry. Absent when nothing came back. | [optional] 
**Agree** | Pointer to [**[]WebSearchInquiryAgreeInner**](WebSearchInquiryAgreeInner.md) | Figures the question is about that two or more sources state. | [optional] 
**Differ** | Pointer to [**[]WebSearchInquiryDifferInner**](WebSearchInquiryDifferInner.md) | One unit with different values across sources — offered to be checked, never settled here. | [optional] 
**Findings** | Pointer to [**[]WebSearchInquiryFindingsInner**](WebSearchInquiryFindingsInner.md) | What the inbound cleaner met in the pages, by code and count only — never the text. | [optional] 
**Flagged** | Pointer to **int32** | How many times the cleaner found text addressed to an assistant rather than a reader (the &#x60;addressed-to-assistant&#x60; finding). The text is still returned, as data. | [optional] 
**Ms** | Pointer to **float32** |  | [optional] 

## Methods

### NewWebSearchInquiry

`func NewWebSearchInquiry(queries []string, read int32, ) *WebSearchInquiry`

NewWebSearchInquiry instantiates a new WebSearchInquiry object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebSearchInquiryWithDefaults

`func NewWebSearchInquiryWithDefaults() *WebSearchInquiry`

NewWebSearchInquiryWithDefaults instantiates a new WebSearchInquiry object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetQueries

`func (o *WebSearchInquiry) GetQueries() []string`

GetQueries returns the Queries field if non-nil, zero value otherwise.

### GetQueriesOk

`func (o *WebSearchInquiry) GetQueriesOk() (*[]string, bool)`

GetQueriesOk returns a tuple with the Queries field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQueries

`func (o *WebSearchInquiry) SetQueries(v []string)`

SetQueries sets Queries field to given value.


### GetRounds

`func (o *WebSearchInquiry) GetRounds() int32`

GetRounds returns the Rounds field if non-nil, zero value otherwise.

### GetRoundsOk

`func (o *WebSearchInquiry) GetRoundsOk() (*int32, bool)`

GetRoundsOk returns a tuple with the Rounds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRounds

`func (o *WebSearchInquiry) SetRounds(v int32)`

SetRounds sets Rounds field to given value.

### HasRounds

`func (o *WebSearchInquiry) HasRounds() bool`

HasRounds returns a boolean if a field has been set.

### GetRead

`func (o *WebSearchInquiry) GetRead() int32`

GetRead returns the Read field if non-nil, zero value otherwise.

### GetReadOk

`func (o *WebSearchInquiry) GetReadOk() (*int32, bool)`

GetReadOk returns a tuple with the Read field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRead

`func (o *WebSearchInquiry) SetRead(v int32)`

SetRead sets Read field to given value.


### GetHops

`func (o *WebSearchInquiry) GetHops() int32`

GetHops returns the Hops field if non-nil, zero value otherwise.

### GetHopsOk

`func (o *WebSearchInquiry) GetHopsOk() (*int32, bool)`

GetHopsOk returns a tuple with the Hops field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHops

`func (o *WebSearchInquiry) SetHops(v int32)`

SetHops sets Hops field to given value.

### HasHops

`func (o *WebSearchInquiry) HasHops() bool`

HasHops returns a boolean if a field has been set.

### GetCovered

`func (o *WebSearchInquiry) GetCovered() bool`

GetCovered returns the Covered field if non-nil, zero value otherwise.

### GetCoveredOk

`func (o *WebSearchInquiry) GetCoveredOk() (*bool, bool)`

GetCoveredOk returns a tuple with the Covered field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCovered

`func (o *WebSearchInquiry) SetCovered(v bool)`

SetCovered sets Covered field to given value.

### HasCovered

`func (o *WebSearchInquiry) HasCovered() bool`

HasCovered returns a boolean if a field has been set.

### GetVerdict

`func (o *WebSearchInquiry) GetVerdict() string`

GetVerdict returns the Verdict field if non-nil, zero value otherwise.

### GetVerdictOk

`func (o *WebSearchInquiry) GetVerdictOk() (*string, bool)`

GetVerdictOk returns a tuple with the Verdict field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVerdict

`func (o *WebSearchInquiry) SetVerdict(v string)`

SetVerdict sets Verdict field to given value.

### HasVerdict

`func (o *WebSearchInquiry) HasVerdict() bool`

HasVerdict returns a boolean if a field has been set.

### GetShare

`func (o *WebSearchInquiry) GetShare() float32`

GetShare returns the Share field if non-nil, zero value otherwise.

### GetShareOk

`func (o *WebSearchInquiry) GetShareOk() (*float32, bool)`

GetShareOk returns a tuple with the Share field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetShare

`func (o *WebSearchInquiry) SetShare(v float32)`

SetShare sets Share field to given value.

### HasShare

`func (o *WebSearchInquiry) HasShare() bool`

HasShare returns a boolean if a field has been set.

### GetAgree

`func (o *WebSearchInquiry) GetAgree() []WebSearchInquiryAgreeInner`

GetAgree returns the Agree field if non-nil, zero value otherwise.

### GetAgreeOk

`func (o *WebSearchInquiry) GetAgreeOk() (*[]WebSearchInquiryAgreeInner, bool)`

GetAgreeOk returns a tuple with the Agree field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgree

`func (o *WebSearchInquiry) SetAgree(v []WebSearchInquiryAgreeInner)`

SetAgree sets Agree field to given value.

### HasAgree

`func (o *WebSearchInquiry) HasAgree() bool`

HasAgree returns a boolean if a field has been set.

### GetDiffer

`func (o *WebSearchInquiry) GetDiffer() []WebSearchInquiryDifferInner`

GetDiffer returns the Differ field if non-nil, zero value otherwise.

### GetDifferOk

`func (o *WebSearchInquiry) GetDifferOk() (*[]WebSearchInquiryDifferInner, bool)`

GetDifferOk returns a tuple with the Differ field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDiffer

`func (o *WebSearchInquiry) SetDiffer(v []WebSearchInquiryDifferInner)`

SetDiffer sets Differ field to given value.

### HasDiffer

`func (o *WebSearchInquiry) HasDiffer() bool`

HasDiffer returns a boolean if a field has been set.

### GetFindings

`func (o *WebSearchInquiry) GetFindings() []WebSearchInquiryFindingsInner`

GetFindings returns the Findings field if non-nil, zero value otherwise.

### GetFindingsOk

`func (o *WebSearchInquiry) GetFindingsOk() (*[]WebSearchInquiryFindingsInner, bool)`

GetFindingsOk returns a tuple with the Findings field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFindings

`func (o *WebSearchInquiry) SetFindings(v []WebSearchInquiryFindingsInner)`

SetFindings sets Findings field to given value.

### HasFindings

`func (o *WebSearchInquiry) HasFindings() bool`

HasFindings returns a boolean if a field has been set.

### GetFlagged

`func (o *WebSearchInquiry) GetFlagged() int32`

GetFlagged returns the Flagged field if non-nil, zero value otherwise.

### GetFlaggedOk

`func (o *WebSearchInquiry) GetFlaggedOk() (*int32, bool)`

GetFlaggedOk returns a tuple with the Flagged field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFlagged

`func (o *WebSearchInquiry) SetFlagged(v int32)`

SetFlagged sets Flagged field to given value.

### HasFlagged

`func (o *WebSearchInquiry) HasFlagged() bool`

HasFlagged returns a boolean if a field has been set.

### GetMs

`func (o *WebSearchInquiry) GetMs() float32`

GetMs returns the Ms field if non-nil, zero value otherwise.

### GetMsOk

`func (o *WebSearchInquiry) GetMsOk() (*float32, bool)`

GetMsOk returns a tuple with the Ms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMs

`func (o *WebSearchInquiry) SetMs(v float32)`

SetMs sets Ms field to given value.

### HasMs

`func (o *WebSearchInquiry) HasMs() bool`

HasMs returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


