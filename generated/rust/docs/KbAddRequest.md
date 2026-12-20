# KbAddRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | Option<**String**> | The file name (with `data`); the title for `text` when none is given. | [optional]
**r#type** | Option<**String**> | A type hint (`pdf`, `docx`); the bytes decide. | [optional]
**data** | Option<**String**> | The whole file, base64, at most 64 MB decoded. | [optional]
**path** | Option<**String**> | A file or folder on this machine (token-gated). | [optional]
**files** | Option<[**Vec<models::KbAddFile>**](KbAddFile.md)> | Many files on this machine in one call (token-gated, gateway 0.200.0+): the base is indexed and written once for all of them. One that cannot be read, or that says the same as a document already there, is in `skipped` with why. | [optional]
**embed** | Option<**bool**> | With `files`: `false` answers once the words are indexed; vectors are made in the background (gateway 0.201.0+). | [optional][default to true]
**recursive** | Option<**bool**> | With a folder: walk subfolders. | [optional][default to true]
**include** | Option<**Vec<String>**> | With a folder: only these extensions (`*.pdf`, `.md`). | [optional]
**url** | Option<**String**> | A public http(s) page, read as Markdown; a link to a video, as its transcript. | [optional]
**text** | Option<**String**> | Plain text or Markdown, up to 4 M characters. | [optional]
**source_url** | Option<**String**> | With `text`: the http(s) address it was read from (gateway 0.184.0+). The document opens there, and a transcript read from a video link is kept as that video, cited at its moments. | [optional]
**wait_ms** | Option<**i32**> | With a recording: how long the answer may be held before it is 202 (gateway 0.184.0+). Default 5000. | [optional]
**title** | Option<**String**> |  | [optional]
**reach** | Option<**String**> | Provenance to record on the document (`internal` narrows a turn that uses it). | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


