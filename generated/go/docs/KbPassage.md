# KbPassage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | &#x60;&lt;doc&gt;#&lt;n&gt;&#x60;, or &#x60;note:&lt;id&gt;&#x60;. | 
**Doc** | Pointer to **string** |  | [optional] 
**Title** | Pointer to **string** |  | [optional] 
**Kind** | Pointer to **string** |  | [optional] 
**Page** | Pointer to **int32** |  | [optional] 
**PageEnd** | Pointer to **int32** | Past &#x60;page&#x60; when one sentence crosses a page break — the passage is the sentence whole. | [optional] 
**Label** | Pointer to **string** | The page number printed on &#x60;page&#x60; (&#x60;&#39;iv&#39;&#x60;, &#x60;&#39;17&#39;&#x60;) — what a reader of the document calls it. Absent when none is printed. | [optional] 
**LabelEnd** | Pointer to **string** | The printed number of &#x60;pageEnd&#x60;, when the passage crosses a page break. | [optional] 
**Section** | Pointer to **string** | The heading path, &#x60; › &#x60;-joined. | [optional] 
**Form** | Pointer to **string** | What the passage is: running prose, mostly list items, or a table (a passage of its own, Markdown rows, cut only between rows with the header row repeated). Absent on a note. | [optional] 
**Text** | **string** |  | 
**Table** | Pointer to [**KbTable**](KbTable.md) |  | [optional] 
**Chars** | Pointer to **int32** |  | [optional] 
**Score** | Pointer to **float32** | The fused rank score (RRF) — only its order means anything. | [optional] 
**Scores** | Pointer to **map[string]float32** | Each lane&#39;s own score (&#x60;text&#x60;, &#x60;vector&#x60;, &#x60;rerank&#x60;), comparable within one query. | [optional] 
**Rerank** | Pointer to **float32** |  | [optional] 
**Lanes** | Pointer to **[]string** |  | [optional] 
**Via** | Pointer to **[]string** | For a graph hit: the node(s) it was reached through. | [optional] 
**Cite** | Pointer to **string** | As the model is told to write it: &#x60;[report.pdf p.12]&#x60;. | [optional] 
**Tags** | Pointer to **[]string** | Its document&#39;s. | [optional] 
**Struck** | Pointer to **string** | Words a law removes, printed &#x60;((like this))&#x60;, followed across the passages they were cut into: &#x60;all&#x60; — nothing in this one is in force (a search puts it after what is, an extraction does not read it); &#x60;start&#x60; — it begins inside a removal that ends within it. Absent otherwise. | [optional] 
**Type** | Pointer to **string** | What it is from: a document&#39;s type, or &#x60;meeting&#x60;, &#x60;note&#x60;, &#x60;chat&#x60; in the Library. | [optional] 
**Origin** | Pointer to **string** | Of one of the person&#39;s records, as a model is told it: &#x60;meeting, 2026-11-03&#x60;. | [optional] 
**Date** | Pointer to **int64** | Of one of the person&#39;s records. | [optional] 
**Status** | Pointer to **string** | A note&#39;s. | [optional] 
**Same** | Pointer to **int32** | How many more passages of the same section say these very words (a caption on every sheet); only the first is returned. | [optional] 
**Cites** | Pointer to **[]string** | A note&#39;s passage ids. | [optional] 

## Methods

### NewKbPassage

`func NewKbPassage(id string, text string, ) *KbPassage`

NewKbPassage instantiates a new KbPassage object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbPassageWithDefaults

`func NewKbPassageWithDefaults() *KbPassage`

NewKbPassageWithDefaults instantiates a new KbPassage object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbPassage) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbPassage) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbPassage) SetId(v string)`

SetId sets Id field to given value.


### GetDoc

`func (o *KbPassage) GetDoc() string`

GetDoc returns the Doc field if non-nil, zero value otherwise.

### GetDocOk

`func (o *KbPassage) GetDocOk() (*string, bool)`

GetDocOk returns a tuple with the Doc field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoc

`func (o *KbPassage) SetDoc(v string)`

SetDoc sets Doc field to given value.

### HasDoc

`func (o *KbPassage) HasDoc() bool`

HasDoc returns a boolean if a field has been set.

### GetTitle

`func (o *KbPassage) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbPassage) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbPassage) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbPassage) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetKind

`func (o *KbPassage) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *KbPassage) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *KbPassage) SetKind(v string)`

SetKind sets Kind field to given value.

### HasKind

`func (o *KbPassage) HasKind() bool`

HasKind returns a boolean if a field has been set.

### GetPage

`func (o *KbPassage) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbPassage) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbPassage) SetPage(v int32)`

SetPage sets Page field to given value.

### HasPage

`func (o *KbPassage) HasPage() bool`

HasPage returns a boolean if a field has been set.

### GetPageEnd

`func (o *KbPassage) GetPageEnd() int32`

GetPageEnd returns the PageEnd field if non-nil, zero value otherwise.

### GetPageEndOk

`func (o *KbPassage) GetPageEndOk() (*int32, bool)`

GetPageEndOk returns a tuple with the PageEnd field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPageEnd

`func (o *KbPassage) SetPageEnd(v int32)`

SetPageEnd sets PageEnd field to given value.

### HasPageEnd

`func (o *KbPassage) HasPageEnd() bool`

HasPageEnd returns a boolean if a field has been set.

### GetLabel

`func (o *KbPassage) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *KbPassage) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *KbPassage) SetLabel(v string)`

SetLabel sets Label field to given value.

### HasLabel

`func (o *KbPassage) HasLabel() bool`

HasLabel returns a boolean if a field has been set.

### GetLabelEnd

`func (o *KbPassage) GetLabelEnd() string`

GetLabelEnd returns the LabelEnd field if non-nil, zero value otherwise.

### GetLabelEndOk

`func (o *KbPassage) GetLabelEndOk() (*string, bool)`

GetLabelEndOk returns a tuple with the LabelEnd field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabelEnd

`func (o *KbPassage) SetLabelEnd(v string)`

SetLabelEnd sets LabelEnd field to given value.

### HasLabelEnd

`func (o *KbPassage) HasLabelEnd() bool`

HasLabelEnd returns a boolean if a field has been set.

### GetSection

`func (o *KbPassage) GetSection() string`

GetSection returns the Section field if non-nil, zero value otherwise.

### GetSectionOk

`func (o *KbPassage) GetSectionOk() (*string, bool)`

GetSectionOk returns a tuple with the Section field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSection

`func (o *KbPassage) SetSection(v string)`

SetSection sets Section field to given value.

### HasSection

`func (o *KbPassage) HasSection() bool`

HasSection returns a boolean if a field has been set.

### GetForm

`func (o *KbPassage) GetForm() string`

GetForm returns the Form field if non-nil, zero value otherwise.

### GetFormOk

`func (o *KbPassage) GetFormOk() (*string, bool)`

GetFormOk returns a tuple with the Form field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetForm

`func (o *KbPassage) SetForm(v string)`

SetForm sets Form field to given value.

### HasForm

`func (o *KbPassage) HasForm() bool`

HasForm returns a boolean if a field has been set.

### GetText

`func (o *KbPassage) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *KbPassage) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *KbPassage) SetText(v string)`

SetText sets Text field to given value.


### GetTable

`func (o *KbPassage) GetTable() KbTable`

GetTable returns the Table field if non-nil, zero value otherwise.

### GetTableOk

`func (o *KbPassage) GetTableOk() (*KbTable, bool)`

GetTableOk returns a tuple with the Table field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTable

`func (o *KbPassage) SetTable(v KbTable)`

SetTable sets Table field to given value.

### HasTable

`func (o *KbPassage) HasTable() bool`

HasTable returns a boolean if a field has been set.

### GetChars

`func (o *KbPassage) GetChars() int32`

GetChars returns the Chars field if non-nil, zero value otherwise.

### GetCharsOk

`func (o *KbPassage) GetCharsOk() (*int32, bool)`

GetCharsOk returns a tuple with the Chars field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChars

`func (o *KbPassage) SetChars(v int32)`

SetChars sets Chars field to given value.

### HasChars

`func (o *KbPassage) HasChars() bool`

HasChars returns a boolean if a field has been set.

### GetScore

`func (o *KbPassage) GetScore() float32`

GetScore returns the Score field if non-nil, zero value otherwise.

### GetScoreOk

`func (o *KbPassage) GetScoreOk() (*float32, bool)`

GetScoreOk returns a tuple with the Score field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScore

`func (o *KbPassage) SetScore(v float32)`

SetScore sets Score field to given value.

### HasScore

`func (o *KbPassage) HasScore() bool`

HasScore returns a boolean if a field has been set.

### GetScores

`func (o *KbPassage) GetScores() map[string]float32`

GetScores returns the Scores field if non-nil, zero value otherwise.

### GetScoresOk

`func (o *KbPassage) GetScoresOk() (*map[string]float32, bool)`

GetScoresOk returns a tuple with the Scores field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScores

`func (o *KbPassage) SetScores(v map[string]float32)`

SetScores sets Scores field to given value.

### HasScores

`func (o *KbPassage) HasScores() bool`

HasScores returns a boolean if a field has been set.

### GetRerank

`func (o *KbPassage) GetRerank() float32`

GetRerank returns the Rerank field if non-nil, zero value otherwise.

### GetRerankOk

`func (o *KbPassage) GetRerankOk() (*float32, bool)`

GetRerankOk returns a tuple with the Rerank field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRerank

`func (o *KbPassage) SetRerank(v float32)`

SetRerank sets Rerank field to given value.

### HasRerank

`func (o *KbPassage) HasRerank() bool`

HasRerank returns a boolean if a field has been set.

### GetLanes

`func (o *KbPassage) GetLanes() []string`

GetLanes returns the Lanes field if non-nil, zero value otherwise.

### GetLanesOk

`func (o *KbPassage) GetLanesOk() (*[]string, bool)`

GetLanesOk returns a tuple with the Lanes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLanes

`func (o *KbPassage) SetLanes(v []string)`

SetLanes sets Lanes field to given value.

### HasLanes

`func (o *KbPassage) HasLanes() bool`

HasLanes returns a boolean if a field has been set.

### GetVia

`func (o *KbPassage) GetVia() []string`

GetVia returns the Via field if non-nil, zero value otherwise.

### GetViaOk

`func (o *KbPassage) GetViaOk() (*[]string, bool)`

GetViaOk returns a tuple with the Via field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVia

`func (o *KbPassage) SetVia(v []string)`

SetVia sets Via field to given value.

### HasVia

`func (o *KbPassage) HasVia() bool`

HasVia returns a boolean if a field has been set.

### GetCite

`func (o *KbPassage) GetCite() string`

GetCite returns the Cite field if non-nil, zero value otherwise.

### GetCiteOk

`func (o *KbPassage) GetCiteOk() (*string, bool)`

GetCiteOk returns a tuple with the Cite field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCite

`func (o *KbPassage) SetCite(v string)`

SetCite sets Cite field to given value.

### HasCite

`func (o *KbPassage) HasCite() bool`

HasCite returns a boolean if a field has been set.

### GetTags

`func (o *KbPassage) GetTags() []string`

GetTags returns the Tags field if non-nil, zero value otherwise.

### GetTagsOk

`func (o *KbPassage) GetTagsOk() (*[]string, bool)`

GetTagsOk returns a tuple with the Tags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTags

`func (o *KbPassage) SetTags(v []string)`

SetTags sets Tags field to given value.

### HasTags

`func (o *KbPassage) HasTags() bool`

HasTags returns a boolean if a field has been set.

### GetStruck

`func (o *KbPassage) GetStruck() string`

GetStruck returns the Struck field if non-nil, zero value otherwise.

### GetStruckOk

`func (o *KbPassage) GetStruckOk() (*string, bool)`

GetStruckOk returns a tuple with the Struck field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStruck

`func (o *KbPassage) SetStruck(v string)`

SetStruck sets Struck field to given value.

### HasStruck

`func (o *KbPassage) HasStruck() bool`

HasStruck returns a boolean if a field has been set.

### GetType

`func (o *KbPassage) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *KbPassage) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *KbPassage) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *KbPassage) HasType() bool`

HasType returns a boolean if a field has been set.

### GetOrigin

`func (o *KbPassage) GetOrigin() string`

GetOrigin returns the Origin field if non-nil, zero value otherwise.

### GetOriginOk

`func (o *KbPassage) GetOriginOk() (*string, bool)`

GetOriginOk returns a tuple with the Origin field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOrigin

`func (o *KbPassage) SetOrigin(v string)`

SetOrigin sets Origin field to given value.

### HasOrigin

`func (o *KbPassage) HasOrigin() bool`

HasOrigin returns a boolean if a field has been set.

### GetDate

`func (o *KbPassage) GetDate() int64`

GetDate returns the Date field if non-nil, zero value otherwise.

### GetDateOk

`func (o *KbPassage) GetDateOk() (*int64, bool)`

GetDateOk returns a tuple with the Date field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDate

`func (o *KbPassage) SetDate(v int64)`

SetDate sets Date field to given value.

### HasDate

`func (o *KbPassage) HasDate() bool`

HasDate returns a boolean if a field has been set.

### GetStatus

`func (o *KbPassage) GetStatus() string`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *KbPassage) GetStatusOk() (*string, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *KbPassage) SetStatus(v string)`

SetStatus sets Status field to given value.

### HasStatus

`func (o *KbPassage) HasStatus() bool`

HasStatus returns a boolean if a field has been set.

### GetSame

`func (o *KbPassage) GetSame() int32`

GetSame returns the Same field if non-nil, zero value otherwise.

### GetSameOk

`func (o *KbPassage) GetSameOk() (*int32, bool)`

GetSameOk returns a tuple with the Same field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSame

`func (o *KbPassage) SetSame(v int32)`

SetSame sets Same field to given value.

### HasSame

`func (o *KbPassage) HasSame() bool`

HasSame returns a boolean if a field has been set.

### GetCites

`func (o *KbPassage) GetCites() []string`

GetCites returns the Cites field if non-nil, zero value otherwise.

### GetCitesOk

`func (o *KbPassage) GetCitesOk() (*[]string, bool)`

GetCitesOk returns a tuple with the Cites field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCites

`func (o *KbPassage) SetCites(v []string)`

SetCites sets Cites field to given value.

### HasCites

`func (o *KbPassage) HasCites() bool`

HasCites returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


