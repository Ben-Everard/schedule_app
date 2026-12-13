# hub_api.api.PeopleApi

## Load the API package
```dart
import 'package:hub_api/api.dart';
```

All URIs are relative to *http://hub.local:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**peopleGet**](PeopleApi.md#peopleget) | **GET** /people | List people
[**peoplePersonIdDelete**](PeopleApi.md#peoplepersoniddelete) | **DELETE** /people/{personId} | Delete a people item
[**peoplePersonIdGet**](PeopleApi.md#peoplepersonidget) | **GET** /people/{personId} | Get one people item
[**peoplePersonIdPatch**](PeopleApi.md#peoplepersonidpatch) | **PATCH** /people/{personId} | Update a people item
[**peoplePost**](PeopleApi.md#peoplepost) | **POST** /people | Create a people item


# **peopleGet**
> BuiltList<Person> peopleGet()

List people

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPeopleApi();

try {
    final response = api.peopleGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling PeopleApi->peopleGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;Person&gt;**](Person.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **peoplePersonIdDelete**
> peoplePersonIdDelete(personId)

Delete a people item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPeopleApi();
final String personId = personId_example; // String | 

try {
    api.peoplePersonIdDelete(personId);
} on DioException catch (e) {
    print('Exception when calling PeopleApi->peoplePersonIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **personId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **peoplePersonIdGet**
> Person peoplePersonIdGet(personId)

Get one people item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPeopleApi();
final String personId = personId_example; // String | 

try {
    final response = api.peoplePersonIdGet(personId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PeopleApi->peoplePersonIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **personId** | **String**|  | 

### Return type

[**Person**](Person.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **peoplePersonIdPatch**
> Person peoplePersonIdPatch(personId, peoplePostRequest)

Update a people item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPeopleApi();
final String personId = personId_example; // String | 
final PeoplePostRequest peoplePostRequest = ; // PeoplePostRequest | 

try {
    final response = api.peoplePersonIdPatch(personId, peoplePostRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PeopleApi->peoplePersonIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **personId** | **String**|  | 
 **peoplePostRequest** | [**PeoplePostRequest**](PeoplePostRequest.md)|  | [optional] 

### Return type

[**Person**](Person.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **peoplePost**
> Person peoplePost(peoplePostRequest)

Create a people item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPeopleApi();
final PeoplePostRequest peoplePostRequest = ; // PeoplePostRequest | 

try {
    final response = api.peoplePost(peoplePostRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PeopleApi->peoplePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **peoplePostRequest** | [**PeoplePostRequest**](PeoplePostRequest.md)|  | [optional] 

### Return type

[**Person**](Person.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

