# KbSearchRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Query** | **string** |  | 
**Limit** | Pointer to **int32** |  | [optional] [default to 10]
**Hops** | Pointer to **int32** | Graph expansion of the best hits; 0 &#x3D; off. | [optional] [default to 1]
**Docs** | Pointer to **[]string** | Only these documents. | [optional] 
**Queries** | Pointer to **[]string** | The caller&#39;s own phrasings, searched too (a gateway before 0.259.0 reads the first 6). | [optional] 
**About** | Pointer to **[]string** | Only passages that name one of these - a model, a plan, a part number - by itself, in a range (&#x60;C-4 through C-9&#x60;) or as its family. | [optional] 
**Rerank** | Pointer to **bool** | &#x60;false&#x60;: skip the reranker. | [optional] [default to true]
**Tables** | Pointer to **bool** | Give each table passage its &#x60;table&#x60;, cell by cell, to draw it. &#x60;GET …/passages/{pid}&#x60; always has it. | [optional] [default to false]
**Count** | Pointer to **[]string** | Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case. | [optional] 
**BudgetMs** | Pointer to **float32** |  | [optional] 
**Filters** | Pointer to [**KbFilters**](KbFilters.md) |  | [optional] 
**Prefer** | Pointer to [**[]KbPreferGroup**](KbPreferGroup.md) | The order of authority, over the base&#39;s own: each step down costs a passage a few places. | [optional] 
**Exclude** | Pointer to **[]string** | Record ids never to answer with (&#x60;chat:…&#x60;) — the conversation that is asking. | [optional] 

## Methods

### NewKbSearchRequest

`func NewKbSearchRequest(query string, ) *KbSearchRequest`

NewKbSearchRequest instantiates a new KbSearchRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbSearchRequestWithDefaults

`func NewKbSearchRequestWithDefaults() *KbSearchRequest`

NewKbSearchRequestWithDefaults instantiates a new KbSearchRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetQuery

`func (o *KbSearchRequest) GetQuery() string`

GetQuery returns the Query field if non-nil, zero value otherwise.

### GetQueryOk

`func (o *KbSearchRequest) GetQueryOk() (*string, bool)`

GetQueryOk returns a tuple with the Query field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQuery

`func (o *KbSearchRequest) SetQuery(v string)`

SetQuery sets Query field to given value.


### GetLimit

`func (o *KbSearchRequest) GetLimit() int32`

GetLimit returns the Limit field if non-nil, zero value otherwise.

### GetLimitOk

`func (o *KbSearchRequest) GetLimitOk() (*int32, bool)`

GetLimitOk returns a tuple with the Limit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLimit

`func (o *KbSearchRequest) SetLimit(v int32)`

SetLimit sets Limit field to given value.

### HasLimit

`func (o *KbSearchRequest) HasLimit() bool`

HasLimit returns a boolean if a field has been set.

### GetHops

`func (o *KbSearchRequest) GetHops() int32`

GetHops returns the Hops field if non-nil, zero value otherwise.

### GetHopsOk

`func (o *KbSearchRequest) GetHopsOk() (*int32, bool)`

GetHopsOk returns a tuple with the Hops field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHops

`func (o *KbSearchRequest) SetHops(v int32)`

SetHops sets Hops field to given value.

### HasHops

`func (o *KbSearchRequest) HasHops() bool`

HasHops returns a boolean if a field has been set.

### GetDocs

`func (o *KbSearchRequest) GetDocs() []string`

GetDocs returns the Docs field if non-nil, zero value otherwise.

### GetDocsOk

`func (o *KbSearchRequest) GetDocsOk() (*[]string, bool)`

GetDocsOk returns a tuple with the Docs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocs

`func (o *KbSearchRequest) SetDocs(v []string)`

SetDocs sets Docs field to given value.

### HasDocs

`func (o *KbSearchRequest) HasDocs() bool`

HasDocs returns a boolean if a field has been set.

### GetQueries

`func (o *KbSearchRequest) GetQueries() []string`

GetQueries returns the Queries field if non-nil, zero value otherwise.

### GetQueriesOk

`func (o *KbSearchRequest) GetQueriesOk() (*[]string, bool)`

GetQueriesOk returns a tuple with the Queries field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQueries

`func (o *KbSearchRequest) SetQueries(v []string)`

SetQueries sets Queries field to given value.

### HasQueries

`func (o *KbSearchRequest) HasQueries() bool`

HasQueries returns a boolean if a field has been set.

### GetAbout

`func (o *KbSearchRequest) GetAbout() []string`

GetAbout returns the About field if non-nil, zero value otherwise.

### GetAboutOk

`func (o *KbSearchRequest) GetAboutOk() (*[]string, bool)`

GetAboutOk returns a tuple with the About field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAbout

`func (o *KbSearchRequest) SetAbout(v []string)`

SetAbout sets About field to given value.

### HasAbout

`func (o *KbSearchRequest) HasAbout() bool`

HasAbout returns a boolean if a field has been set.

### GetRerank

`func (o *KbSearchRequest) GetRerank() bool`

GetRerank returns the Rerank field if non-nil, zero value otherwise.

### GetRerankOk

`func (o *KbSearchRequest) GetRerankOk() (*bool, bool)`

GetRerankOk returns a tuple with the Rerank field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRerank

`func (o *KbSearchRequest) SetRerank(v bool)`

SetRerank sets Rerank field to given value.

### HasRerank

`func (o *KbSearchRequest) HasRerank() bool`

HasRerank returns a boolean if a field has been set.

### GetTables

`func (o *KbSearchRequest) GetTables() bool`

GetTables returns the Tables field if non-nil, zero value otherwise.

### GetTablesOk

`func (o *KbSearchRequest) GetTablesOk() (*bool, bool)`

GetTablesOk returns a tuple with the Tables field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTables

`func (o *KbSearchRequest) SetTables(v bool)`

SetTables sets Tables field to given value.

### HasTables

`func (o *KbSearchRequest) HasTables() bool`

HasTables returns a boolean if a field has been set.

### GetCount

`func (o *KbSearchRequest) GetCount() []string`

GetCount returns the Count field if non-nil, zero value otherwise.

### GetCountOk

`func (o *KbSearchRequest) GetCountOk() (*[]string, bool)`

GetCountOk returns a tuple with the Count field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCount

`func (o *KbSearchRequest) SetCount(v []string)`

SetCount sets Count field to given value.

### HasCount

`func (o *KbSearchRequest) HasCount() bool`

HasCount returns a boolean if a field has been set.

### GetBudgetMs

`func (o *KbSearchRequest) GetBudgetMs() float32`

GetBudgetMs returns the BudgetMs field if non-nil, zero value otherwise.

### GetBudgetMsOk

`func (o *KbSearchRequest) GetBudgetMsOk() (*float32, bool)`

GetBudgetMsOk returns a tuple with the BudgetMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBudgetMs

`func (o *KbSearchRequest) SetBudgetMs(v float32)`

SetBudgetMs sets BudgetMs field to given value.

### HasBudgetMs

`func (o *KbSearchRequest) HasBudgetMs() bool`

HasBudgetMs returns a boolean if a field has been set.

### GetFilters

`func (o *KbSearchRequest) GetFilters() KbFilters`

GetFilters returns the Filters field if non-nil, zero value otherwise.

### GetFiltersOk

`func (o *KbSearchRequest) GetFiltersOk() (*KbFilters, bool)`

GetFiltersOk returns a tuple with the Filters field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFilters

`func (o *KbSearchRequest) SetFilters(v KbFilters)`

SetFilters sets Filters field to given value.

### HasFilters

`func (o *KbSearchRequest) HasFilters() bool`

HasFilters returns a boolean if a field has been set.

### GetPrefer

`func (o *KbSearchRequest) GetPrefer() []KbPreferGroup`

GetPrefer returns the Prefer field if non-nil, zero value otherwise.

### GetPreferOk

`func (o *KbSearchRequest) GetPreferOk() (*[]KbPreferGroup, bool)`

GetPreferOk returns a tuple with the Prefer field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPrefer

`func (o *KbSearchRequest) SetPrefer(v []KbPreferGroup)`

SetPrefer sets Prefer field to given value.

### HasPrefer

`func (o *KbSearchRequest) HasPrefer() bool`

HasPrefer returns a boolean if a field has been set.

### GetExclude

`func (o *KbSearchRequest) GetExclude() []string`

GetExclude returns the Exclude field if non-nil, zero value otherwise.

### GetExcludeOk

`func (o *KbSearchRequest) GetExcludeOk() (*[]string, bool)`

GetExcludeOk returns a tuple with the Exclude field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExclude

`func (o *KbSearchRequest) SetExclude(v []string)`

SetExclude sets Exclude field to given value.

### HasExclude

`func (o *KbSearchRequest) HasExclude() bool`

HasExclude returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


