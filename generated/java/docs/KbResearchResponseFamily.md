

# KbResearchResponseFamily

The table family read for the question, as data (events kb-research.js readFamily): when the answer is a row of one kind of table repeated per schedule — the same title line, or with none the same columns — every such table in the document, in page order, each schedule with its name (its lead-in lines), page and citation, and only the rows the question names (`rowsOnly`). Identical rows are one group whose `also` names every other schedule they serve. Complete even when the block had room for only some of it. Null when the question asked of no such family. 

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**title** | **String** | The tables&#39; title line; empty for a family of columns. |  |
|**columns** | **String** | The column headings after the first, lower-cased, for a family with no title. |  [optional] |
|**doc** | **String** |  |  |
|**k** | **String** | The view key for links into the document, when this gateway signs them. |  [optional] |
|**tables** | **Integer** | How many tables of the family were read. |  |
|**rowsOnly** | **Boolean** | Only the rows the question names are given (false: every table whole). |  |
|**groups** | [**List&lt;KbResearchResponseFamilyGroupsInner&gt;**](KbResearchResponseFamilyGroupsInner.md) |  |  |



