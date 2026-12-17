# chatpanel.model.VideoTranscriptRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**url** | **String** | An http(s) link: a YouTube video, a media file, or a page that plays one. | [optional] 
**path** | **String** | The full path of a video or audio file on this machine (the owner's own client, on this machine). | [optional] 
**media** | **BuiltList&lt;String&gt;** | With `url`: addresses the person's own tab saw the page's player load, tried before the page. | [optional] 
**title** | **String** | With `url`: what the page calls it. | [optional] 
**waitMs** | **int** | How long the answer may be held before it is 202. | [optional] [default to 20000]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


