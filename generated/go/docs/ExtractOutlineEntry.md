# ExtractOutlineEntry

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Title** | **string** |  | 
**Page** | **int32** | The page it points at (1-based); 0 when it points nowhere. | 
**Level** | **int32** | 1 for a top-level entry, 2 under it. | 

## Methods

### NewExtractOutlineEntry

`func NewExtractOutlineEntry(title string, page int32, level int32, ) *ExtractOutlineEntry`

NewExtractOutlineEntry instantiates a new ExtractOutlineEntry object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewExtractOutlineEntryWithDefaults

`func NewExtractOutlineEntryWithDefaults() *ExtractOutlineEntry`

NewExtractOutlineEntryWithDefaults instantiates a new ExtractOutlineEntry object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTitle

`func (o *ExtractOutlineEntry) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *ExtractOutlineEntry) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *ExtractOutlineEntry) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetPage

`func (o *ExtractOutlineEntry) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *ExtractOutlineEntry) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *ExtractOutlineEntry) SetPage(v int32)`

SetPage sets Page field to given value.


### GetLevel

`func (o *ExtractOutlineEntry) GetLevel() int32`

GetLevel returns the Level field if non-nil, zero value otherwise.

### GetLevelOk

`func (o *ExtractOutlineEntry) GetLevelOk() (*int32, bool)`

GetLevelOk returns a tuple with the Level field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLevel

`func (o *ExtractOutlineEntry) SetLevel(v int32)`

SetLevel sets Level field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


