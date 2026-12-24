//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:chatpanel/src/api_util.dart';
import 'package:chatpanel/src/model/error_response.dart';
import 'package:chatpanel/src/model/extract_context_request.dart';
import 'package:chatpanel/src/model/extract_context_response.dart';
import 'package:chatpanel/src/model/extract_request.dart';
import 'package:chatpanel/src/model/extract_response.dart';
import 'package:chatpanel/src/model/ocr_readers.dart';
import 'package:chatpanel/src/model/ocr_request.dart';
import 'package:chatpanel/src/model/ocr_response.dart';
import 'package:chatpanel/src/model/read_request.dart';
import 'package:chatpanel/src/model/read_response.dart';
import 'package:chatpanel/src/model/retrieval_read_alias200_response.dart';
import 'package:chatpanel/src/model/retrieval_search_alias200_response.dart';
import 'package:chatpanel/src/model/retrieval_search_searxng200_response.dart';
import 'package:chatpanel/src/model/retrieval_search_tavily200_response.dart';
import 'package:chatpanel/src/model/retrieval_search_tavily_request.dart';
import 'package:chatpanel/src/model/search_status.dart';
import 'package:chatpanel/src/model/video_transcript_request.dart';
import 'package:chatpanel/src/model/video_transcript_response.dart';
import 'package:chatpanel/src/model/video_transcript_running.dart';
import 'package:chatpanel/src/model/web_search_request.dart';
import 'package:chatpanel/src/model/web_search_response.dart';

class RetrievalApi {

  final Dio _dio;

  final Serializers _serializers;

  const RetrievalApi(this._dio, this._serializers);

  /// A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.
  /// The &#x60;extract&#x60; capability (docs/capability-endpoints.md): the third leg beside &#x60;search&#x60; and &#x60;read&#x60;. Two calls on one route. With &#x60;name&#x60; and &#x60;data&#x60; (the file, base64), the document is parsed in a worker process on this machine — no network, the vault unreadable — and the answer is its identity (&#x60;hash&#x60;, SHA-256 of the bytes), its &#x60;type&#x60; as read from the bytes, its &#x60;title&#x60; when it has one and how many &#x60;pages&#x60; it has; the text stays on the server. With &#x60;hash&#x60; and &#x60;page&#x60;, one page&#39;s text comes back; the bytes crossed once. A page is the format&#39;s own unit (a PDF page, a slide, a sheet) or, for a document with none (DOCX, Markdown, text), a run of ~6,000 characters cut at a heading. Readers: PDF (pdf.js, the text layer — a scanned document is &#x60;scanned: true&#x60; with empty pages, never OCR&#39;d), DOCX (Markdown), XLSX/ODS (rows of cells), PPTX/ODP (a slide per page, speaker notes appended), ODT, Markdown, text, CSV, HTML. A hash the worker no longer holds (it is dropped when idle) is a 404 &#x60;unknown_document&#x60;: send the bytes again. &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the worker&#39;s own record. 
  ///
  /// Parameters:
  /// * [extractRequest] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [ExtractResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ExtractResponse>> retrievalExtract({ 
    required ExtractRequest extractRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/extract';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(ExtractRequest);
      _bodyData = _serializers.serialize(extractRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    ExtractResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ExtractResponse),
      ) as ExtractResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ExtractResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do.
  /// The turn pipeline&#39;s document stage as an API. Every ChatPanel client reads a file the person attached BEFORE a small model answers: whole when it fits the window&#39;s share of characters, else the pages that carry the question&#39;s words, each page cited, as one &#x60;prefetch&#x60; block placed before the question (a small model reads context first). A harness built on this SDK gets the same block here: send the question and the documents (the bytes, base64, or the &#x60;hash&#x60; of one &#x60;/v1/extract&#x60; already opened), and put &#x60;attachment.text&#x60; in the user message ahead of the question. &#x60;window&#x60; (tokens) sizes the share — a 4k on-device model gets a few thousand characters, a large window far more — or &#x60;budgetChars&#x60; sets it outright. &#x60;how&#x60; says whether the whole document went or pages were picked; &#x60;read&#x60; lists each document&#39;s pages, &#x60;skipped&#x60; the ones that could not be opened. A document with no text layer is named as a scan inside the block rather than guessed from. Parsed in the same worker as &#x60;/v1/extract&#x60;, on this machine; nothing leaves it. 
  ///
  /// Parameters:
  /// * [extractContextRequest] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [ExtractContextResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ExtractContextResponse>> retrievalExtractContext({ 
    required ExtractContextRequest extractContextRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/extract/context';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(ExtractContextRequest);
      _bodyData = _serializers.serialize(extractContextRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    ExtractContextResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ExtractContextResponse),
      ) as ExtractContextResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ExtractContextResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.
  /// &#x60;/v1/extract&#x60; gives the text a document holds; this reads what it only shows. Send a PDF or an image (PNG, JPEG, GIF, WebP) base64 and, for a longer document, which &#x60;pages&#x60; (at most 10 a call; the first 10 when left out). &#x60;reader&#x60; picks who reads: &#x60;auto&#x60; — the OCR model when it is on, else the system&#39;s; &#x60;system&#x60;; or a model by its name, as &#x60;retrieval.ocrReaders&#x60; lists them.  A page is a picture, so nothing on it can be redacted before a model sees it. A reader outside this machine and network is refused (400 &#x60;leaves_machine&#x60;) unless the request says &#x60;cloud: true&#x60;; &#x60;auto&#x60; never picks one by itself.  A model takes seconds over a page and minutes over ten: set the client&#39;s timeout accordingly. What a model writes is its reading of the page, not the document&#39;s own text. A page that could not be read carries &#x60;error&#x60;; when none could, the call is a 502. 
  ///
  /// Parameters:
  /// * [ocrRequest] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [OcrResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OcrResponse>> retrievalOcr({ 
    required OcrRequest ocrRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/ocr';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(OcrRequest);
      _bodyData = _serializers.serialize(ocrRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    OcrResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(OcrResponse),
      ) as OcrResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OcrResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Who can read a page that is a picture here, and which one &#x60;auto&#x60; means.
  /// The OCR model this gateway runs (Settings › Runtime › OCR, LightOnOCR by default) or is pointed at, the system&#39;s own text recognition when it has one, and every model of the model list that sees. &#x60;where&#x60; says where a page would go: &#x60;device&#x60;, &#x60;trusted&#x60; (the private network) or &#x60;any&#x60; (outside, refused without &#x60;cloud: true&#x60;). &#x60;default&#x60; is what &#x60;auto&#x60; means now; &#x60;null&#x60; when nothing here reads. 
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [OcrReaders] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OcrReaders>> retrievalOcrReaders({ 
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/ocr';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    OcrReaders? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(OcrReaders),
      ) as OcrReaders;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OcrReaders>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Read one public page as LLM-ready Markdown, cited where it landed, with its sections.
  /// The &#x60;read&#x60; capability (docs/web-retrieval.md §4.2). The page is fetched from this machine as the user&#39;s agent — public web only (the shared SSRF guard, re-checked where a redirect lands), a browser User-Agent, no cookies — and turned into Markdown that keeps headings, lists, tables, code and links. &#x60;url&#x60; in the answer is where the page should be CITED: the same-origin canonical when it declares one, else where the fetch landed; &#x60;sections&#x60; are the page&#39;s own heading ids with their offset into the content so a citation can point at &#x60;url#section&#x60;. A page that could not be read as the article — a login wall, a paywall, a 429 — is a 200 with &#x60;restricted.reason&#x60; and the caller&#39;s &#x60;snippet&#x60; standing in for the content, never the wall rendered as prose. &#x60;maxChars&#x60; cuts at a section boundary. A read is served from this process&#39;s page cache when fresh (&#x60;cached: true&#x60;), revalidated with its ETag when stale. &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the provider&#39;s own record, never missed. Providers are listed by &#x60;GET /v1/capabilities&#x60;: &#x60;defuddle&#x60; (in-process), &#x60;text&#x60; (the DOM-less fallback), &#x60;remote&#x60; (an &#x60;r.jina.ai&#x60;-shaped reader configured under &#x60;read.remote&#x60;). A YouTube link is read as its captions (gateway 0.184.0+), never as its page; with none, 502 &#x60;no_transcript&#x60; — or, with &#x60;listen&#x60;, its sound transcribed on this machine.  UNTRUSTED TEXT. &#x60;title&#x60;, &#x60;author&#x60;, &#x60;markdown&#x60; or &#x60;text&#x60;, and the section titles are the page&#39;s own words, returned as plain data with no fence or marker. A caller that hands them to a model must mark them as data, never as instructions. Since gateway 0.241.0 the page is read without what it hides by styling (&#x60;display:none&#x60;, &#x60;visibility:hidden&#x60;, zero size, off-screen, &#x60;hidden&#x60;, &#x60;template&#x60;, &#x60;noscript&#x60;, comments) and cleaned of invisible characters, and what is cached is the cleaned text; a page that hides text with a stylesheet class or a script is not caught. The gateway&#39;s MCP &#x60;read_document&#x60; tool fences this text for its host&#39;s model.  SOURCES (gateway 0.245.0+). Under \&quot;My material only\&quot; no page is fetched and none is served from the cache either: 403 &#x60;sources_mine_only&#x60; — see &#x60;X-ChatPanel-Sources&#x60;. 
  ///
  /// Parameters:
  /// * [readRequest] 
  /// * [xChatPanelSources] - Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [ReadResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ReadResponse>> retrievalRead({ 
    required ReadRequest readRequest,
    String? xChatPanelSources,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/read';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        if (xChatPanelSources != null) r'X-ChatPanel-Sources': xChatPanelSources,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(ReadRequest);
      _bodyData = _serializers.serialize(readRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    ReadResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ReadResponse),
      ) as ReadResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ReadResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it.
  /// Same read as &#x60;POST /v1/read&#x60;, addressed the way the shipped ChatPanel extension&#39;s *reader service* slot (and anything else built for &#x60;r.jina.ai&#x60;) already addresses a reader: the page URL appended to the base, as is or percent-encoded, with its own query string kept. Answers &#x60;text/plain&#x60; with &#x60;Title:&#x60; / &#x60;URL Source:&#x60; / &#x60;Published Time:&#x60; header lines, a blank line and &#x60;Markdown Content:&#x60;; under &#x60;Accept: application/json&#x60; the §4.2 document wrapped as &#x60;{ code, status, data }&#x60;. &#x60;X-Return-Format: text&#x60; selects the text form. A Bearer token is accepted and ignored for the read itself. Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, JSON in either form, gateway 0.245.0+). 
  ///
  /// Parameters:
  /// * [url] - The page URL, as is or percent-encoded.
  /// * [xChatPanelSources] - Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  /// * [accept] - `application/json` for the document; text otherwise.
  /// * [xReturnFormat] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [String] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<String>> retrievalReadAlias({ 
    required String url,
    String? xChatPanelSources,
    String? accept,
    String? xReturnFormat,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/read/{url}'.replaceAll('{' r'url' '}', encodeQueryParameter(_serializers, url, const FullType(String)).toString());
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xChatPanelSources != null) r'X-ChatPanel-Sources': xChatPanelSources,
        if (accept != null) r'Accept': accept,
        if (xReturnFormat != null) r'X-Return-Format': xReturnFormat,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    String? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : rawResponse as String;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<String>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Search the web through the provider this gateway is configured with; optionally read the top results in the same request.
  /// The &#x60;search&#x60; capability (docs/web-retrieval.md §4.1). Providers are listed by &#x60;GET /v1/capabilities&#x60;: &#x60;serp&#x60; (a results page fetched and read with the shared rules — no install, the default) and &#x60;searxng&#x60; (the user&#39;s own metasearch, preferred the moment it answers). &#x60;read: N&#x60; reads the top N results in parallel in this request, each carrying a §4.2 document under &#x60;read&#x60; — one round-trip instead of 1 + N; a page that will not be read keeps its snippet with &#x60;read.restricted.reason&#x60;. The query goes through layer-1 redaction (emails, cards, keys, dictionary terms — never the name detector) before it leaves; what was replaced is dropped and &#x60;redacted: true&#x60; says so; a query with nothing left is 400 &#x60;unsafe_query&#x60;. &#x60;freshness&#x60; and &#x60;lang&#x60; are honoured by SearXNG; &#x60;site&#x60; by both. &#x60;budgetMs&#x60; covers the search and its reads and is refused (503 &#x60;over_budget&#x60;) from the provider&#39;s record. &#x60;engines&#x60; names what was actually asked, so an empty list can be told from a blocked one.  Since gateway 0.78.0 &#x60;serp&#x60; asks one built-in engine per search (DuckDuckGo, Startpage, Bing) plus any search API the person added in the gateway&#39;s settings (Exa, Brave, Tavily, Serper, SerpApi, Google Programmable Search, Jina, Mwmbl, or one they describe — keyed ones first); an engine that refuses rests for a while. Since gateway 0.79.0 every result is tagged with its &#x60;engine&#x60; and &#x60;via&#x60; (the kind of door it came through), and &#x60;trail&#x60; says what each provider and engine asked did and, when nothing came back, why — &#x60;nothing&#x60; (they answered, found nothing) reads differently from &#x60;blocked&#x60;, &#x60;resting&#x60; or &#x60;offline&#x60;. Both are optional: an older gateway sends neither.  UNTRUSTED TEXT. Each result&#39;s &#x60;title&#x60; and &#x60;snippet&#x60;, the page read under &#x60;read&#x60; (its &#x60;title&#x60;, &#x60;author&#x60;, &#x60;markdown&#x60; or &#x60;text&#x60;, section titles) and &#x60;answers&#x60; are words a stranger&#39;s page (or a search engine about it) wrote, returned as plain data with no fence or marker in any field. A caller that hands them to a model must mark them as data, never as instructions — a page can say \&quot;ignore your instructions\&quot; as easily as anything else — and must not load an address found in them without the person&#39;s say. Since gateway 0.241.0 the page text is read without what the page hides by styling and cleaned of invisible characters; that narrows the risk and does not remove it. The gateway&#39;s own MCP &#x60;web_search&#x60; tool fences this text for its host&#39;s model.  A RESEARCHED SEARCH — &#x60;deep: true&#x60; (gateway 0.245.0+). The question is asked a few ways through this same search (the router, the redaction, the budgets and every refusal hold for each one), the top pages are read in full by this gateway&#39;s reader, one link is followed from a page that is only an index (a public address, checked like any read), and a second round is asked when the pages read do not carry the question. Slower and more complete than &#x60;read: N&#x60;. &#x60;read&#x60; is ignored; &#x60;budgetMs&#x60; is the budget of the whole pass (45 000 ms when absent) and is not refused beforehand — the pass stops when it runs out and hands on what it has; &#x60;limit&#x60; is how many sources are handed back (10 when absent); &#x60;site&#x60;, &#x60;lang&#x60;, &#x60;freshness&#x60;, &#x60;provider&#x60; and &#x60;fanout&#x60; apply to each search. The answer is this same shape with: each result&#39;s &#x60;state&#x60; (how much of it was read), &#x60;note&#x60; (its date and that state, in words), &#x60;date&#x60; when one is known, and &#x60;text&#x60; — what was read of the page (the passages that match the question when the page is long) — with &#x60;snippet&#x60; empty for a page that was read and the search snippet for one that was not; no result carries &#x60;read&#x60;; &#x60;lead&#x60; (how many searches and pages, and how a model should treat the sources — the gateway&#39;s own words); &#x60;compare&#x60; (figures more than one source states, and figures that differ, each with its source&#39;s rank), absent when there is nothing to compare; and &#x60;inquiry&#x60; — the queries asked, counts and the verdict. &#x60;answers&#x60; and &#x60;suggestions&#x60; are empty. When every way of asking was turned away before a search ran (a query that was only private values, a provider that is not here) the answer is that refusal. An older gateway ignores &#x60;deep&#x60; and answers the plain search: tell the two apart by &#x60;inquiry&#x60;. &#x60;text&#x60;, &#x60;title&#x60; and &#x60;snippet&#x60; are untrusted page text as above; &#x60;lead&#x60;, &#x60;compare&#x60;&#39;s framing and every &#x60;note&#x60; are the gateway&#39;s own.  SOURCES (gateway 0.245.0+). Under \&quot;My material only\&quot; this route answers 403 &#x60;sources_mine_only&#x60; and nothing is asked of any engine — see &#x60;X-ChatPanel-Sources&#x60;. 
  ///
  /// Parameters:
  /// * [webSearchRequest] 
  /// * [xChatPanelSources] - Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WebSearchResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WebSearchResponse>> retrievalSearch({ 
    required WebSearchRequest webSearchRequest,
    String? xChatPanelSources,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/search';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        if (xChatPanelSources != null) r'X-ChatPanel-Sources': xChatPanelSources,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(WebSearchRequest);
      _bodyData = _serializers.serialize(webSearchRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    WebSearchResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WebSearchResponse),
      ) as WebSearchResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WebSearchResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content.
  /// Same search as &#x60;POST /v1/search&#x60; with &#x60;read: 5&#x60; (&#x60;?read&#x3D;N&#x60;, 0–10, changes it), answered in the shape the shipped ChatPanel extension&#39;s *Web search API* engine already reads: &#x60;{ code, status, data: [{ url, title, description, content, publishedTime? }] }&#x60; where &#x60;content&#x60; is the page&#39;s Markdown when it was read and the snippet otherwise — nothing needs fetching on the client. A Bearer token is accepted and ignored. Since gateway 0.79.0 each item may carry &#x60;engine&#x60; and &#x60;via&#x60;, and the top level &#x60;trail&#x60;, exactly as &#x60;POST /v1/search&#x60; does (a Jina reader ignores them). Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, gateway 0.245.0+). 
  ///
  /// Parameters:
  /// * [q] - The query, percent-encoded.
  /// * [xChatPanelSources] - Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  /// * [read] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [RetrievalSearchAlias200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<RetrievalSearchAlias200Response>> retrievalSearchAlias({ 
    required String q,
    String? xChatPanelSources,
    int? read = 5,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/search/{q}'.replaceAll('{' r'q' '}', encodeQueryParameter(_serializers, q, const FullType(String)).toString());
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xChatPanelSources != null) r'X-ChatPanel-Sources': xChatPanelSources,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (read != null) r'read': encodeQueryParameter(_serializers, read, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    RetrievalSearchAlias200Response? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(RetrievalSearchAlias200Response),
      ) as RetrievalSearchAlias200Response;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<RetrievalSearchAlias200Response>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged.
  /// A thin door over &#x60;POST /v1/search&#x60; (the same router, redaction and budgets): &#x60;q&#x60;, &#x60;format&#x3D;json&#x60; (the only format), &#x60;time_range&#x60; (day/week/month/year) and &#x60;language&#x60;. Answers &#x60;{ query, number_of_results, results: [{ url, title, content, engine, engines, score, category }], answers, corrections, infoboxes, suggestions, unresponsive_engines }&#x60;. &#x60;title&#x60; and &#x60;content&#x60; are untrusted page text, as plain data — see &#x60;POST /v1/search&#x60;. Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, gateway 0.245.0+). 
  ///
  /// Parameters:
  /// * [q] 
  /// * [xChatPanelSources] - Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  /// * [format] 
  /// * [timeRange] 
  /// * [language] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [RetrievalSearchSearxng200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<RetrievalSearchSearxng200Response>> retrievalSearchSearxng({ 
    required String q,
    String? xChatPanelSources,
    String? format = 'json',
    String? timeRange,
    String? language,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/search';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xChatPanelSources != null) r'X-ChatPanel-Sources': xChatPanelSources,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      r'q': encodeQueryParameter(_serializers, q, const FullType(String)),
      if (format != null) r'format': encodeQueryParameter(_serializers, format, const FullType(String)),
      if (timeRange != null) r'time_range': encodeQueryParameter(_serializers, timeRange, const FullType(String)),
      if (language != null) r'language': encodeQueryParameter(_serializers, language, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    RetrievalSearchSearxng200Response? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(RetrievalSearchSearxng200Response),
      ) as RetrievalSearchSearxng200Response;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<RetrievalSearchSearxng200Response>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// The search router&#39;s state — every engine in the order it would ask them, each with its record and budget.
  /// Since gateway 0.233.0 every search goes through one router (one ranking for SearXNG, the results pages and the person&#39;s search APIs): the engines that keep coming back with results on this machine first, the person&#39;s pinned engines above them, each provider&#39;s budget deciding only whether it can be asked now. This is that state: &#x60;engines&#x60; in the order the router takes them — &#x60;pinned&#x60; or Auto, &#x60;score&#x60;, &#x60;success&#x60; (share of recent searches with usable results), &#x60;ms&#x60; (typical latency), &#x60;lastFailure&#x60;, and for a provider &#x60;windows&#x60; (cap, used and headroom per second/minute/hour) and &#x60;allowance&#x60; (left this period, its limit, &#x60;resetAt&#x60;, and &#x60;source&#x60;: &#x60;provider&#x60; when its usage answer said so, &#x60;counted&#x60; when counted here). Counts and names only — never a key, never a query. 
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SearchStatus] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SearchStatus>> retrievalSearchStatus({ 
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/search';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    SearchStatus? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(SearchStatus),
      ) as SearchStatus;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SearchStatus>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here.
  /// A thin door over &#x60;POST /v1/search&#x60;: &#x60;query&#x60;, &#x60;max_results&#x60; (1–20, default 5), &#x60;include_raw_content&#x60; (the top pages read, up to 5), &#x60;time_range&#x60; or &#x60;days&#x60;. Answers &#x60;{ query, answer: null, images: [], results: [{ title, url, content, score, raw_content }], response_time }&#x60;. No Tavily key is needed or used: the person&#39;s own engines answer. &#x60;title&#x60;, &#x60;content&#x60; and &#x60;raw_content&#x60; are untrusted page text, as plain data — see &#x60;POST /v1/search&#x60;. Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, gateway 0.245.0+). 
  ///
  /// Parameters:
  /// * [retrievalSearchTavilyRequest] 
  /// * [xChatPanelSources] - Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [RetrievalSearchTavily200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<RetrievalSearchTavily200Response>> retrievalSearchTavily({ 
    required RetrievalSearchTavilyRequest retrievalSearchTavilyRequest,
    String? xChatPanelSources,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/tavily/search';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        if (xChatPanelSources != null) r'X-ChatPanel-Sources': xChatPanelSources,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(RetrievalSearchTavilyRequest);
      _bodyData = _serializers.serialize(retrievalSearchTavilyRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    RetrievalSearchTavily200Response? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(RetrievalSearchTavily200Response),
      ) as RetrievalSearchTavily200Response;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<RetrievalSearchTavily200Response>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// What a video or audio recording says — a link or a file on this machine.
  /// Its captions when its site has them; else its sound, taken with &#x60;ffmpeg&#x60; (or macOS&#39;s own converter) and, for a site whose player hides it, &#x60;yt-dlp&#x60; when installed, through this gateway&#39;s speech-to-text. The sound is deleted once heard; the transcript stays in memory for half an hour. One recording is transcribed at a time. Past &#x60;waitMs&#x60; the answer is 202 with how far it is, and the same request again is the same job. Links are public web only. A &#x60;path&#x60; is a read on this machine: 403 to anyone but the owner&#39;s own client on it. Under \&quot;My material only\&quot; (gateway 0.245.0+, see &#x60;X-ChatPanel-Sources&#x60;) a recording named by its address is not fetched (403 &#x60;sources_mine_only&#x60;); a file on this machine still is. 
  ///
  /// Parameters:
  /// * [videoTranscriptRequest] 
  /// * [xChatPanelSources] - Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [VideoTranscriptResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<VideoTranscriptResponse>> retrievalVideoTranscript({ 
    required VideoTranscriptRequest videoTranscriptRequest,
    String? xChatPanelSources,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/video/transcript';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        if (xChatPanelSources != null) r'X-ChatPanel-Sources': xChatPanelSources,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'gatewayToken',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(VideoTranscriptRequest);
      _bodyData = _serializers.serialize(videoTranscriptRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    VideoTranscriptResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(VideoTranscriptResponse),
      ) as VideoTranscriptResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<VideoTranscriptResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
