# WebSearchResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Rank** | **int32** |  | 
**Url** | **string** |  | 
**Title** | **string** |  | 
**Snippet** | **string** |  | 
**Engine** | Pointer to **string** | The engine that produced it (SearXNG: the first of &#x60;engines&#x60;; serp: the engine asked — &#x60;duckduckgo&#x60;, &#x60;startpage&#x60;, &#x60;bing&#x60;, or &#x60;api:&lt;id&gt;&#x60; for a search API such as &#x60;api:exa&#x60;). Since gateway 0.79.0 every result carries it; the provider id when nothing finer is known. | [optional] 
**Via** | Pointer to **string** | The kind of door it came through: &#x60;gateway&#x60; · &#x60;searxng&#x60; · &#x60;api&#x60; (a search API) · &#x60;page&#x60; (a results page read) · &#x60;browser&#x60; (the person&#39;s own browser). A client meeting a value it does not know shows it as it is. Since gateway 0.79.0. | [optional] 
**Engines** | Pointer to **[]string** | Every engine that returned it — SearXNG&#39;s own, or (since gateway 0.233.0) the engines a fan-out asked. | [optional] 
**Score** | Pointer to **float32** | SearXNG&#39;s fused score. | [optional] 
**PublishedDate** | Pointer to **string** |  | [optional] 
**Read** | Pointer to [**ReadResponse**](ReadResponse.md) | Present for the top &#x60;read&#x60; results. Never on a researched search (&#x60;deep&#x60;), whose results carry &#x60;text&#x60;. | [optional] 
**Note** | Pointer to **string** | A researched search (&#x60;deep&#x60;, gateway 0.245.0+): the source&#39;s date and how much of it was read, in the gateway&#39;s own words — and, for a page reached by following a link, the rank of the source that linked it. | [optional] 
**State** | Pointer to **string** | A researched search: how much of the source was read — &#x60;full&#x60; · &#x60;parts&#x60; (a long page: the passages that match the question) · &#x60;cut&#x60; (only its beginning could be read) · &#x60;engine&#x60; (not opened: the text the search engine sent) · &#x60;snippet&#x60; (it could not be read: the search snippet) · &#x60;unread&#x60; (not opened: the search snippet). A client meeting a value it does not know shows it as it is. Since gateway 0.245.0. | [optional] 
**Date** | Pointer to **string** | A researched search: the source&#39;s date as &#x60;YYYY-MM-DD&#x60;, when the page or its result states one. Since gateway 0.245.0. | [optional] 
**Text** | Pointer to **string** | A researched search: what was read of the page, for a &#x60;state&#x60; of &#x60;full&#x60;, &#x60;parts&#x60;, &#x60;cut&#x60; or &#x60;engine&#x60; — untrusted page text, as plain data. Absent for &#x60;snippet&#x60; and &#x60;unread&#x60;, whose words are in &#x60;snippet&#x60;. Since gateway 0.245.0. | [optional] 

## Methods

### NewWebSearchResult

`func NewWebSearchResult(rank int32, url string, title string, snippet string, ) *WebSearchResult`

NewWebSearchResult instantiates a new WebSearchResult object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebSearchResultWithDefaults

`func NewWebSearchResultWithDefaults() *WebSearchResult`

NewWebSearchResultWithDefaults instantiates a new WebSearchResult object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetRank

`func (o *WebSearchResult) GetRank() int32`

GetRank returns the Rank field if non-nil, zero value otherwise.

### GetRankOk

`func (o *WebSearchResult) GetRankOk() (*int32, bool)`

GetRankOk returns a tuple with the Rank field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRank

`func (o *WebSearchResult) SetRank(v int32)`

SetRank sets Rank field to given value.


### GetUrl

`func (o *WebSearchResult) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *WebSearchResult) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *WebSearchResult) SetUrl(v string)`

SetUrl sets Url field to given value.


### GetTitle

`func (o *WebSearchResult) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *WebSearchResult) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *WebSearchResult) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetSnippet

`func (o *WebSearchResult) GetSnippet() string`

GetSnippet returns the Snippet field if non-nil, zero value otherwise.

### GetSnippetOk

`func (o *WebSearchResult) GetSnippetOk() (*string, bool)`

GetSnippetOk returns a tuple with the Snippet field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSnippet

`func (o *WebSearchResult) SetSnippet(v string)`

SetSnippet sets Snippet field to given value.


### GetEngine

`func (o *WebSearchResult) GetEngine() string`

GetEngine returns the Engine field if non-nil, zero value otherwise.

### GetEngineOk

`func (o *WebSearchResult) GetEngineOk() (*string, bool)`

GetEngineOk returns a tuple with the Engine field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEngine

`func (o *WebSearchResult) SetEngine(v string)`

SetEngine sets Engine field to given value.

### HasEngine

`func (o *WebSearchResult) HasEngine() bool`

HasEngine returns a boolean if a field has been set.

### GetVia

`func (o *WebSearchResult) GetVia() string`

GetVia returns the Via field if non-nil, zero value otherwise.

### GetViaOk

`func (o *WebSearchResult) GetViaOk() (*string, bool)`

GetViaOk returns a tuple with the Via field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVia

`func (o *WebSearchResult) SetVia(v string)`

SetVia sets Via field to given value.

### HasVia

`func (o *WebSearchResult) HasVia() bool`

HasVia returns a boolean if a field has been set.

### GetEngines

`func (o *WebSearchResult) GetEngines() []string`

GetEngines returns the Engines field if non-nil, zero value otherwise.

### GetEnginesOk

`func (o *WebSearchResult) GetEnginesOk() (*[]string, bool)`

GetEnginesOk returns a tuple with the Engines field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEngines

`func (o *WebSearchResult) SetEngines(v []string)`

SetEngines sets Engines field to given value.

### HasEngines

`func (o *WebSearchResult) HasEngines() bool`

HasEngines returns a boolean if a field has been set.

### GetScore

`func (o *WebSearchResult) GetScore() float32`

GetScore returns the Score field if non-nil, zero value otherwise.

### GetScoreOk

`func (o *WebSearchResult) GetScoreOk() (*float32, bool)`

GetScoreOk returns a tuple with the Score field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScore

`func (o *WebSearchResult) SetScore(v float32)`

SetScore sets Score field to given value.

### HasScore

`func (o *WebSearchResult) HasScore() bool`

HasScore returns a boolean if a field has been set.

### GetPublishedDate

`func (o *WebSearchResult) GetPublishedDate() string`

GetPublishedDate returns the PublishedDate field if non-nil, zero value otherwise.

### GetPublishedDateOk

`func (o *WebSearchResult) GetPublishedDateOk() (*string, bool)`

GetPublishedDateOk returns a tuple with the PublishedDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPublishedDate

`func (o *WebSearchResult) SetPublishedDate(v string)`

SetPublishedDate sets PublishedDate field to given value.

### HasPublishedDate

`func (o *WebSearchResult) HasPublishedDate() bool`

HasPublishedDate returns a boolean if a field has been set.

### GetRead

`func (o *WebSearchResult) GetRead() ReadResponse`

GetRead returns the Read field if non-nil, zero value otherwise.

### GetReadOk

`func (o *WebSearchResult) GetReadOk() (*ReadResponse, bool)`

GetReadOk returns a tuple with the Read field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRead

`func (o *WebSearchResult) SetRead(v ReadResponse)`

SetRead sets Read field to given value.

### HasRead

`func (o *WebSearchResult) HasRead() bool`

HasRead returns a boolean if a field has been set.

### GetNote

`func (o *WebSearchResult) GetNote() string`

GetNote returns the Note field if non-nil, zero value otherwise.

### GetNoteOk

`func (o *WebSearchResult) GetNoteOk() (*string, bool)`

GetNoteOk returns a tuple with the Note field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNote

`func (o *WebSearchResult) SetNote(v string)`

SetNote sets Note field to given value.

### HasNote

`func (o *WebSearchResult) HasNote() bool`

HasNote returns a boolean if a field has been set.

### GetState

`func (o *WebSearchResult) GetState() string`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *WebSearchResult) GetStateOk() (*string, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *WebSearchResult) SetState(v string)`

SetState sets State field to given value.

### HasState

`func (o *WebSearchResult) HasState() bool`

HasState returns a boolean if a field has been set.

### GetDate

`func (o *WebSearchResult) GetDate() string`

GetDate returns the Date field if non-nil, zero value otherwise.

### GetDateOk

`func (o *WebSearchResult) GetDateOk() (*string, bool)`

GetDateOk returns a tuple with the Date field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDate

`func (o *WebSearchResult) SetDate(v string)`

SetDate sets Date field to given value.

### HasDate

`func (o *WebSearchResult) HasDate() bool`

HasDate returns a boolean if a field has been set.

### GetText

`func (o *WebSearchResult) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *WebSearchResult) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *WebSearchResult) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *WebSearchResult) HasText() bool`

HasText returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


