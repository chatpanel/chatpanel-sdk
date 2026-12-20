# chatpanel.model.KbAddRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** | The file name (with `data`); the title for `text` when none is given. | [optional] 
**type** | **String** | A type hint (`pdf`, `docx`); the bytes decide. | [optional] 
**data** | **String** | The whole file, base64, at most 64 MB decoded. | [optional] 
**path** | **String** | A file or folder on this machine (token-gated). | [optional] 
**files** | [**BuiltList&lt;KbAddFile&gt;**](KbAddFile.md) | Many files on this machine in one call (token-gated, gateway 0.200.0+): the base is indexed and written once for all of them. One that cannot be read, or that says the same as a document already there, is in `skipped` with why. | [optional] 
**embed** | **bool** | With `files`: `false` answers once the words are indexed; vectors are made in the background (gateway 0.201.0+). | [optional] [default to true]
**recursive** | **bool** | With a folder: walk subfolders. | [optional] [default to true]
**include** | **BuiltList&lt;String&gt;** | With a folder: only these extensions (`*.pdf`, `.md`). | [optional] 
**url** | **String** | A public http(s) page, read as Markdown; a link to a video, as its transcript. | [optional] 
**text** | **String** | Plain text or Markdown, up to 4 M characters. | [optional] 
**sourceUrl** | **String** | With `text`: the http(s) address it was read from (gateway 0.184.0+). The document opens there, and a transcript read from a video link is kept as that video, cited at its moments. | [optional] 
**waitMs** | **int** | With a recording: how long the answer may be held before it is 202 (gateway 0.184.0+). Default 5000. | [optional] 
**title** | **String** |  | [optional] 
**reach** | **String** | Provenance to record on the document (`internal` narrows a turn that uses it). | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


