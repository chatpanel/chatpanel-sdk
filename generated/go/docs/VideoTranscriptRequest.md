# VideoTranscriptRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Url** | Pointer to **string** | An http(s) link: a YouTube video, a media file, or a page that plays one. | [optional] 
**Path** | Pointer to **string** | The full path of a video or audio file on this machine (the owner&#39;s own client, on this machine). | [optional] 
**Media** | Pointer to **[]string** | With &#x60;url&#x60;: addresses the person&#39;s own tab saw the page&#39;s player load, tried before the page. | [optional] 
**Title** | Pointer to **string** | With &#x60;url&#x60;: what the page calls it. | [optional] 
**WaitMs** | Pointer to **int32** | How long the answer may be held before it is 202. | [optional] [default to 20000]

## Methods

### NewVideoTranscriptRequest

`func NewVideoTranscriptRequest() *VideoTranscriptRequest`

NewVideoTranscriptRequest instantiates a new VideoTranscriptRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewVideoTranscriptRequestWithDefaults

`func NewVideoTranscriptRequestWithDefaults() *VideoTranscriptRequest`

NewVideoTranscriptRequestWithDefaults instantiates a new VideoTranscriptRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetUrl

`func (o *VideoTranscriptRequest) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *VideoTranscriptRequest) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *VideoTranscriptRequest) SetUrl(v string)`

SetUrl sets Url field to given value.

### HasUrl

`func (o *VideoTranscriptRequest) HasUrl() bool`

HasUrl returns a boolean if a field has been set.

### GetPath

`func (o *VideoTranscriptRequest) GetPath() string`

GetPath returns the Path field if non-nil, zero value otherwise.

### GetPathOk

`func (o *VideoTranscriptRequest) GetPathOk() (*string, bool)`

GetPathOk returns a tuple with the Path field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPath

`func (o *VideoTranscriptRequest) SetPath(v string)`

SetPath sets Path field to given value.

### HasPath

`func (o *VideoTranscriptRequest) HasPath() bool`

HasPath returns a boolean if a field has been set.

### GetMedia

`func (o *VideoTranscriptRequest) GetMedia() []string`

GetMedia returns the Media field if non-nil, zero value otherwise.

### GetMediaOk

`func (o *VideoTranscriptRequest) GetMediaOk() (*[]string, bool)`

GetMediaOk returns a tuple with the Media field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMedia

`func (o *VideoTranscriptRequest) SetMedia(v []string)`

SetMedia sets Media field to given value.

### HasMedia

`func (o *VideoTranscriptRequest) HasMedia() bool`

HasMedia returns a boolean if a field has been set.

### GetTitle

`func (o *VideoTranscriptRequest) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *VideoTranscriptRequest) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *VideoTranscriptRequest) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *VideoTranscriptRequest) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetWaitMs

`func (o *VideoTranscriptRequest) GetWaitMs() int32`

GetWaitMs returns the WaitMs field if non-nil, zero value otherwise.

### GetWaitMsOk

`func (o *VideoTranscriptRequest) GetWaitMsOk() (*int32, bool)`

GetWaitMsOk returns a tuple with the WaitMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWaitMs

`func (o *VideoTranscriptRequest) SetWaitMs(v int32)`

SetWaitMs sets WaitMs field to given value.

### HasWaitMs

`func (o *VideoTranscriptRequest) HasWaitMs() bool`

HasWaitMs returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


