
# KbMark

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **docs** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **urls** | **kotlin.collections.List&lt;kotlin.String&gt;** | Every version of what is published there. |  [optional] |
| **withTag** | **kotlin.String** |  |  [optional] |
| **tags** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **addTags** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **removeTags** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **validFrom** | [**java.time.LocalDate**](java.time.LocalDate.md) |  |  [optional] |
| **validTo** | [**java.time.LocalDate**](java.time.LocalDate.md) |  |  [optional] |
| **basis** | **kotlin.String** | What the dates rest on. |  [optional] |
| **proposed** | **kotlin.Boolean** | Published, not adopted: it holds on no day. |  [optional] |
| **excluded** | **kotlin.Boolean** | Kept, and never read. |  [optional] |
| **official** | **kotlin.String** | Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused. |  [optional] |
| **why** | **kotlin.String** | Why it is excluded. |  [optional] |
| **guides** | [**kotlin.collections.List&lt;KbGuideMark&gt;**](KbGuideMark.md) | Pages that say where the rest is, beyond those found; or one found that is none (&#x60;off&#x60;). Replaces what was said before. |  [optional] |



