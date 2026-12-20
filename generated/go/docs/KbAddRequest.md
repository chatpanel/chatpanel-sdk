# KbAddRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | Pointer to **string** | The file name (with &#x60;data&#x60;); the title for &#x60;text&#x60; when none is given. | [optional] 
**Type** | Pointer to **string** | A type hint (&#x60;pdf&#x60;, &#x60;docx&#x60;); the bytes decide. | [optional] 
**Data** | Pointer to **string** | The whole file, base64, at most 64 MB decoded. | [optional] 
**Path** | Pointer to **string** | A file or folder on this machine (token-gated). | [optional] 
**Files** | Pointer to [**[]KbAddFile**](KbAddFile.md) | Many files on this machine in one call (token-gated, gateway 0.200.0+): the base is indexed and written once for all of them. One that cannot be read, or that says the same as a document already there, is in &#x60;skipped&#x60; with why. | [optional] 
**Embed** | Pointer to **bool** | With &#x60;files&#x60;: &#x60;false&#x60; answers once the words are indexed; vectors are made in the background (gateway 0.201.0+). | [optional] [default to true]
**Recursive** | Pointer to **bool** | With a folder: walk subfolders. | [optional] [default to true]
**Include** | Pointer to **[]string** | With a folder: only these extensions (&#x60;*.pdf&#x60;, &#x60;.md&#x60;). | [optional] 
**Url** | Pointer to **string** | A public http(s) page, read as Markdown; a link to a video, as its transcript. | [optional] 
**Text** | Pointer to **string** | Plain text or Markdown, up to 4 M characters. | [optional] 
**SourceUrl** | Pointer to **string** | With &#x60;text&#x60;: the http(s) address it was read from (gateway 0.184.0+). The document opens there, and a transcript read from a video link is kept as that video, cited at its moments. | [optional] 
**WaitMs** | Pointer to **int32** | With a recording: how long the answer may be held before it is 202 (gateway 0.184.0+). Default 5000. | [optional] 
**Title** | Pointer to **string** |  | [optional] 
**Reach** | Pointer to **string** | Provenance to record on the document (&#x60;internal&#x60; narrows a turn that uses it). | [optional] 

## Methods

### NewKbAddRequest

`func NewKbAddRequest() *KbAddRequest`

NewKbAddRequest instantiates a new KbAddRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbAddRequestWithDefaults

`func NewKbAddRequestWithDefaults() *KbAddRequest`

NewKbAddRequestWithDefaults instantiates a new KbAddRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *KbAddRequest) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *KbAddRequest) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *KbAddRequest) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *KbAddRequest) HasName() bool`

HasName returns a boolean if a field has been set.

### GetType

`func (o *KbAddRequest) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *KbAddRequest) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *KbAddRequest) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *KbAddRequest) HasType() bool`

HasType returns a boolean if a field has been set.

### GetData

`func (o *KbAddRequest) GetData() string`

GetData returns the Data field if non-nil, zero value otherwise.

### GetDataOk

`func (o *KbAddRequest) GetDataOk() (*string, bool)`

GetDataOk returns a tuple with the Data field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetData

`func (o *KbAddRequest) SetData(v string)`

SetData sets Data field to given value.

### HasData

`func (o *KbAddRequest) HasData() bool`

HasData returns a boolean if a field has been set.

### GetPath

`func (o *KbAddRequest) GetPath() string`

GetPath returns the Path field if non-nil, zero value otherwise.

### GetPathOk

`func (o *KbAddRequest) GetPathOk() (*string, bool)`

GetPathOk returns a tuple with the Path field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPath

`func (o *KbAddRequest) SetPath(v string)`

SetPath sets Path field to given value.

### HasPath

`func (o *KbAddRequest) HasPath() bool`

HasPath returns a boolean if a field has been set.

### GetFiles

`func (o *KbAddRequest) GetFiles() []KbAddFile`

GetFiles returns the Files field if non-nil, zero value otherwise.

### GetFilesOk

`func (o *KbAddRequest) GetFilesOk() (*[]KbAddFile, bool)`

GetFilesOk returns a tuple with the Files field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFiles

`func (o *KbAddRequest) SetFiles(v []KbAddFile)`

SetFiles sets Files field to given value.

### HasFiles

`func (o *KbAddRequest) HasFiles() bool`

HasFiles returns a boolean if a field has been set.

### GetEmbed

`func (o *KbAddRequest) GetEmbed() bool`

GetEmbed returns the Embed field if non-nil, zero value otherwise.

### GetEmbedOk

`func (o *KbAddRequest) GetEmbedOk() (*bool, bool)`

GetEmbedOk returns a tuple with the Embed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEmbed

`func (o *KbAddRequest) SetEmbed(v bool)`

SetEmbed sets Embed field to given value.

### HasEmbed

`func (o *KbAddRequest) HasEmbed() bool`

HasEmbed returns a boolean if a field has been set.

### GetRecursive

`func (o *KbAddRequest) GetRecursive() bool`

GetRecursive returns the Recursive field if non-nil, zero value otherwise.

### GetRecursiveOk

`func (o *KbAddRequest) GetRecursiveOk() (*bool, bool)`

GetRecursiveOk returns a tuple with the Recursive field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRecursive

`func (o *KbAddRequest) SetRecursive(v bool)`

SetRecursive sets Recursive field to given value.

### HasRecursive

`func (o *KbAddRequest) HasRecursive() bool`

HasRecursive returns a boolean if a field has been set.

### GetInclude

`func (o *KbAddRequest) GetInclude() []string`

GetInclude returns the Include field if non-nil, zero value otherwise.

### GetIncludeOk

`func (o *KbAddRequest) GetIncludeOk() (*[]string, bool)`

GetIncludeOk returns a tuple with the Include field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInclude

`func (o *KbAddRequest) SetInclude(v []string)`

SetInclude sets Include field to given value.

### HasInclude

`func (o *KbAddRequest) HasInclude() bool`

HasInclude returns a boolean if a field has been set.

### GetUrl

`func (o *KbAddRequest) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *KbAddRequest) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *KbAddRequest) SetUrl(v string)`

SetUrl sets Url field to given value.

### HasUrl

`func (o *KbAddRequest) HasUrl() bool`

HasUrl returns a boolean if a field has been set.

### GetText

`func (o *KbAddRequest) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *KbAddRequest) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *KbAddRequest) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *KbAddRequest) HasText() bool`

HasText returns a boolean if a field has been set.

### GetSourceUrl

`func (o *KbAddRequest) GetSourceUrl() string`

GetSourceUrl returns the SourceUrl field if non-nil, zero value otherwise.

### GetSourceUrlOk

`func (o *KbAddRequest) GetSourceUrlOk() (*string, bool)`

GetSourceUrlOk returns a tuple with the SourceUrl field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSourceUrl

`func (o *KbAddRequest) SetSourceUrl(v string)`

SetSourceUrl sets SourceUrl field to given value.

### HasSourceUrl

`func (o *KbAddRequest) HasSourceUrl() bool`

HasSourceUrl returns a boolean if a field has been set.

### GetWaitMs

`func (o *KbAddRequest) GetWaitMs() int32`

GetWaitMs returns the WaitMs field if non-nil, zero value otherwise.

### GetWaitMsOk

`func (o *KbAddRequest) GetWaitMsOk() (*int32, bool)`

GetWaitMsOk returns a tuple with the WaitMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWaitMs

`func (o *KbAddRequest) SetWaitMs(v int32)`

SetWaitMs sets WaitMs field to given value.

### HasWaitMs

`func (o *KbAddRequest) HasWaitMs() bool`

HasWaitMs returns a boolean if a field has been set.

### GetTitle

`func (o *KbAddRequest) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbAddRequest) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbAddRequest) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbAddRequest) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetReach

`func (o *KbAddRequest) GetReach() string`

GetReach returns the Reach field if non-nil, zero value otherwise.

### GetReachOk

`func (o *KbAddRequest) GetReachOk() (*string, bool)`

GetReachOk returns a tuple with the Reach field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReach

`func (o *KbAddRequest) SetReach(v string)`

SetReach sets Reach field to given value.

### HasReach

`func (o *KbAddRequest) HasReach() bool`

HasReach returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


