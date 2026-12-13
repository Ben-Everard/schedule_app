# hub_api.api.PlacesApi

## Load the API package
```dart
import 'package:hub_api/api.dart';
```

All URIs are relative to *http://hub.local:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**placesGet**](PlacesApi.md#placesget) | **GET** /places | List places
[**placesPlaceIdDelete**](PlacesApi.md#placesplaceiddelete) | **DELETE** /places/{placeId} | Delete a places item
[**placesPlaceIdGet**](PlacesApi.md#placesplaceidget) | **GET** /places/{placeId} | Get one places item
[**placesPlaceIdPatch**](PlacesApi.md#placesplaceidpatch) | **PATCH** /places/{placeId} | Update a places item
[**placesPost**](PlacesApi.md#placespost) | **POST** /places | Create a places item


# **placesGet**
> BuiltList<Place> placesGet()

List places

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPlacesApi();

try {
    final response = api.placesGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling PlacesApi->placesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;Place&gt;**](Place.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **placesPlaceIdDelete**
> placesPlaceIdDelete(placeId)

Delete a places item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPlacesApi();
final String placeId = placeId_example; // String | 

try {
    api.placesPlaceIdDelete(placeId);
} on DioException catch (e) {
    print('Exception when calling PlacesApi->placesPlaceIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **placeId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **placesPlaceIdGet**
> Place placesPlaceIdGet(placeId)

Get one places item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPlacesApi();
final String placeId = placeId_example; // String | 

try {
    final response = api.placesPlaceIdGet(placeId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PlacesApi->placesPlaceIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **placeId** | **String**|  | 

### Return type

[**Place**](Place.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **placesPlaceIdPatch**
> Place placesPlaceIdPatch(placeId, placesPostRequest)

Update a places item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPlacesApi();
final String placeId = placeId_example; // String | 
final PlacesPostRequest placesPostRequest = ; // PlacesPostRequest | 

try {
    final response = api.placesPlaceIdPatch(placeId, placesPostRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PlacesApi->placesPlaceIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **placeId** | **String**|  | 
 **placesPostRequest** | [**PlacesPostRequest**](PlacesPostRequest.md)|  | [optional] 

### Return type

[**Place**](Place.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **placesPost**
> Place placesPost(placesPostRequest)

Create a places item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getPlacesApi();
final PlacesPostRequest placesPostRequest = ; // PlacesPostRequest | 

try {
    final response = api.placesPost(placesPostRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PlacesApi->placesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **placesPostRequest** | [**PlacesPostRequest**](PlacesPostRequest.md)|  | [optional] 

### Return type

[**Place**](Place.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

