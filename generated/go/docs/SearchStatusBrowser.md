# SearchStatusBrowser

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Setting** | Pointer to **string** | What the person chose: &#x60;own&#x60; (the default) · &#x60;separate&#x60; · &#x60;off&#x60;. | [optional] 
**Lane** | Pointer to **string** | What reads them now: &#x60;own&#x60; (their browser, in the background) · &#x60;separate&#x60; (the gateway&#39;s own profile) · &#x60;http&#x60; (no browser). | [optional] 
**Says** | Pointer to **string** | The same in a sentence, for a person. | [optional] 
**Own** | Pointer to [**SearchStatusBrowserOwn**](SearchStatusBrowserOwn.md) |  | [optional] 
**Separate** | Pointer to [**SearchStatusBrowserSeparate**](SearchStatusBrowserSeparate.md) |  | [optional] 

## Methods

### NewSearchStatusBrowser

`func NewSearchStatusBrowser() *SearchStatusBrowser`

NewSearchStatusBrowser instantiates a new SearchStatusBrowser object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSearchStatusBrowserWithDefaults

`func NewSearchStatusBrowserWithDefaults() *SearchStatusBrowser`

NewSearchStatusBrowserWithDefaults instantiates a new SearchStatusBrowser object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSetting

`func (o *SearchStatusBrowser) GetSetting() string`

GetSetting returns the Setting field if non-nil, zero value otherwise.

### GetSettingOk

`func (o *SearchStatusBrowser) GetSettingOk() (*string, bool)`

GetSettingOk returns a tuple with the Setting field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSetting

`func (o *SearchStatusBrowser) SetSetting(v string)`

SetSetting sets Setting field to given value.

### HasSetting

`func (o *SearchStatusBrowser) HasSetting() bool`

HasSetting returns a boolean if a field has been set.

### GetLane

`func (o *SearchStatusBrowser) GetLane() string`

GetLane returns the Lane field if non-nil, zero value otherwise.

### GetLaneOk

`func (o *SearchStatusBrowser) GetLaneOk() (*string, bool)`

GetLaneOk returns a tuple with the Lane field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLane

`func (o *SearchStatusBrowser) SetLane(v string)`

SetLane sets Lane field to given value.

### HasLane

`func (o *SearchStatusBrowser) HasLane() bool`

HasLane returns a boolean if a field has been set.

### GetSays

`func (o *SearchStatusBrowser) GetSays() string`

GetSays returns the Says field if non-nil, zero value otherwise.

### GetSaysOk

`func (o *SearchStatusBrowser) GetSaysOk() (*string, bool)`

GetSaysOk returns a tuple with the Says field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSays

`func (o *SearchStatusBrowser) SetSays(v string)`

SetSays sets Says field to given value.

### HasSays

`func (o *SearchStatusBrowser) HasSays() bool`

HasSays returns a boolean if a field has been set.

### GetOwn

`func (o *SearchStatusBrowser) GetOwn() SearchStatusBrowserOwn`

GetOwn returns the Own field if non-nil, zero value otherwise.

### GetOwnOk

`func (o *SearchStatusBrowser) GetOwnOk() (*SearchStatusBrowserOwn, bool)`

GetOwnOk returns a tuple with the Own field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOwn

`func (o *SearchStatusBrowser) SetOwn(v SearchStatusBrowserOwn)`

SetOwn sets Own field to given value.

### HasOwn

`func (o *SearchStatusBrowser) HasOwn() bool`

HasOwn returns a boolean if a field has been set.

### GetSeparate

`func (o *SearchStatusBrowser) GetSeparate() SearchStatusBrowserSeparate`

GetSeparate returns the Separate field if non-nil, zero value otherwise.

### GetSeparateOk

`func (o *SearchStatusBrowser) GetSeparateOk() (*SearchStatusBrowserSeparate, bool)`

GetSeparateOk returns a tuple with the Separate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSeparate

`func (o *SearchStatusBrowser) SetSeparate(v SearchStatusBrowserSeparate)`

SetSeparate sets Separate field to given value.

### HasSeparate

`func (o *SearchStatusBrowser) HasSeparate() bool`

HasSeparate returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


