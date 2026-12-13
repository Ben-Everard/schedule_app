# hub_api.api.NudgesApi

## Load the API package
```dart
import 'package:hub_api/api.dart';
```

All URIs are relative to *http://hub.local:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**nudgesGet**](NudgesApi.md#nudgesget) | **GET** /nudges | List nudges
[**nudgesNudgeIdDelete**](NudgesApi.md#nudgesnudgeiddelete) | **DELETE** /nudges/{nudgeId} | Delete a nudges item
[**nudgesNudgeIdDonePost**](NudgesApi.md#nudgesnudgeiddonepost) | **POST** /nudges/{nudgeId}/done | Mark a nudge done
[**nudgesNudgeIdGet**](NudgesApi.md#nudgesnudgeidget) | **GET** /nudges/{nudgeId} | Get one nudges item
[**nudgesNudgeIdLaterPost**](NudgesApi.md#nudgesnudgeidlaterpost) | **POST** /nudges/{nudgeId}/later | Snooze a nudge
[**nudgesNudgeIdPatch**](NudgesApi.md#nudgesnudgeidpatch) | **PATCH** /nudges/{nudgeId} | Update a nudges item
[**nudgesPost**](NudgesApi.md#nudgespost) | **POST** /nudges | Create a nudges item


# **nudgesGet**
> BuiltList<Nudge> nudgesGet()

List nudges

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getNudgesApi();

try {
    final response = api.nudgesGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling NudgesApi->nudgesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;Nudge&gt;**](Nudge.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **nudgesNudgeIdDelete**
> nudgesNudgeIdDelete(nudgeId)

Delete a nudges item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getNudgesApi();
final String nudgeId = nudgeId_example; // String | 

try {
    api.nudgesNudgeIdDelete(nudgeId);
} on DioException catch (e) {
    print('Exception when calling NudgesApi->nudgesNudgeIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nudgeId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **nudgesNudgeIdDonePost**
> Nudge nudgesNudgeIdDonePost(nudgeId)

Mark a nudge done

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getNudgesApi();
final String nudgeId = nudgeId_example; // String | 

try {
    final response = api.nudgesNudgeIdDonePost(nudgeId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling NudgesApi->nudgesNudgeIdDonePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nudgeId** | **String**|  | 

### Return type

[**Nudge**](Nudge.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **nudgesNudgeIdGet**
> Nudge nudgesNudgeIdGet(nudgeId)

Get one nudges item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getNudgesApi();
final String nudgeId = nudgeId_example; // String | 

try {
    final response = api.nudgesNudgeIdGet(nudgeId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling NudgesApi->nudgesNudgeIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nudgeId** | **String**|  | 

### Return type

[**Nudge**](Nudge.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **nudgesNudgeIdLaterPost**
> Nudge nudgesNudgeIdLaterPost(nudgeId)

Snooze a nudge

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getNudgesApi();
final String nudgeId = nudgeId_example; // String | 

try {
    final response = api.nudgesNudgeIdLaterPost(nudgeId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling NudgesApi->nudgesNudgeIdLaterPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nudgeId** | **String**|  | 

### Return type

[**Nudge**](Nudge.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **nudgesNudgeIdPatch**
> Nudge nudgesNudgeIdPatch(nudgeId, nudgesPostRequest)

Update a nudges item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getNudgesApi();
final String nudgeId = nudgeId_example; // String | 
final NudgesPostRequest nudgesPostRequest = ; // NudgesPostRequest | 

try {
    final response = api.nudgesNudgeIdPatch(nudgeId, nudgesPostRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling NudgesApi->nudgesNudgeIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nudgeId** | **String**|  | 
 **nudgesPostRequest** | [**NudgesPostRequest**](NudgesPostRequest.md)|  | [optional] 

### Return type

[**Nudge**](Nudge.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **nudgesPost**
> Nudge nudgesPost(nudgesPostRequest)

Create a nudges item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getNudgesApi();
final NudgesPostRequest nudgesPostRequest = ; // NudgesPostRequest | 

try {
    final response = api.nudgesPost(nudgesPostRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling NudgesApi->nudgesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nudgesPostRequest** | [**NudgesPostRequest**](NudgesPostRequest.md)|  | [optional] 

### Return type

[**Nudge**](Nudge.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

