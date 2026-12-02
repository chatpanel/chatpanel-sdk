# ContextChunk

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Source** | [**ContextChunkSource**](ContextChunkSource.md) |  | 
**Title** | Pointer to **string** |  | [optional] 
**Content** | **string** |  | 
**RawScore** | Pointer to **float32** | The provider&#39;s own score (not comparable across providers). | [optional] 
**Score** | **float32** | 0–1 within this answer, after fusion. | 
**Tokens** | **int32** |  | 
**At** | Pointer to **int64** |  | [optional] 
**Meta** | Pointer to **map[string]interface{}** | For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. | [optional] 

## Methods

### NewContextChunk

`func NewContextChunk(id string, source ContextChunkSource, content string, score float32, tokens int32, ) *ContextChunk`

NewContextChunk instantiates a new ContextChunk object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextChunkWithDefaults

`func NewContextChunkWithDefaults() *ContextChunk`

NewContextChunkWithDefaults instantiates a new ContextChunk object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *ContextChunk) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *ContextChunk) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *ContextChunk) SetId(v string)`

SetId sets Id field to given value.


### GetSource

`func (o *ContextChunk) GetSource() ContextChunkSource`

GetSource returns the Source field if non-nil, zero value otherwise.

### GetSourceOk

`func (o *ContextChunk) GetSourceOk() (*ContextChunkSource, bool)`

GetSourceOk returns a tuple with the Source field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSource

`func (o *ContextChunk) SetSource(v ContextChunkSource)`

SetSource sets Source field to given value.


### GetTitle

`func (o *ContextChunk) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *ContextChunk) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *ContextChunk) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *ContextChunk) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetContent

`func (o *ContextChunk) GetContent() string`

GetContent returns the Content field if non-nil, zero value otherwise.

### GetContentOk

`func (o *ContextChunk) GetContentOk() (*string, bool)`

GetContentOk returns a tuple with the Content field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetContent

`func (o *ContextChunk) SetContent(v string)`

SetContent sets Content field to given value.


### GetRawScore

`func (o *ContextChunk) GetRawScore() float32`

GetRawScore returns the RawScore field if non-nil, zero value otherwise.

### GetRawScoreOk

`func (o *ContextChunk) GetRawScoreOk() (*float32, bool)`

GetRawScoreOk returns a tuple with the RawScore field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRawScore

`func (o *ContextChunk) SetRawScore(v float32)`

SetRawScore sets RawScore field to given value.

### HasRawScore

`func (o *ContextChunk) HasRawScore() bool`

HasRawScore returns a boolean if a field has been set.

### GetScore

`func (o *ContextChunk) GetScore() float32`

GetScore returns the Score field if non-nil, zero value otherwise.

### GetScoreOk

`func (o *ContextChunk) GetScoreOk() (*float32, bool)`

GetScoreOk returns a tuple with the Score field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScore

`func (o *ContextChunk) SetScore(v float32)`

SetScore sets Score field to given value.


### GetTokens

`func (o *ContextChunk) GetTokens() int32`

GetTokens returns the Tokens field if non-nil, zero value otherwise.

### GetTokensOk

`func (o *ContextChunk) GetTokensOk() (*int32, bool)`

GetTokensOk returns a tuple with the Tokens field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTokens

`func (o *ContextChunk) SetTokens(v int32)`

SetTokens sets Tokens field to given value.


### GetAt

`func (o *ContextChunk) GetAt() int64`

GetAt returns the At field if non-nil, zero value otherwise.

### GetAtOk

`func (o *ContextChunk) GetAtOk() (*int64, bool)`

GetAtOk returns a tuple with the At field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAt

`func (o *ContextChunk) SetAt(v int64)`

SetAt sets At field to given value.

### HasAt

`func (o *ContextChunk) HasAt() bool`

HasAt returns a boolean if a field has been set.

### GetMeta

`func (o *ContextChunk) GetMeta() map[string]interface{}`

GetMeta returns the Meta field if non-nil, zero value otherwise.

### GetMetaOk

`func (o *ContextChunk) GetMetaOk() (*map[string]interface{}, bool)`

GetMetaOk returns a tuple with the Meta field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMeta

`func (o *ContextChunk) SetMeta(v map[string]interface{})`

SetMeta sets Meta field to given value.

### HasMeta

`func (o *ContextChunk) HasMeta() bool`

HasMeta returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


