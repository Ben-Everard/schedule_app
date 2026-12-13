# hub_api.api.DayviewApi

## Load the API package
```dart
import 'package:hub_api/api.dart';
```

All URIs are relative to *http://hub.local:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**dayviewGet**](DayviewApi.md#dayviewget) | **GET** /dayview | Get the current DayView for Mom (audience-filtered, versioned)


# **dayviewGet**
> DayView dayviewGet(date)

Get the current DayView for Mom (audience-filtered, versioned)

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getDayviewApi();
final String date = ; // String | 

try {
    final response = api.dayviewGet(date);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DayviewApi->dayviewGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **date** | [**String**](.md)|  | [optional] 

### Return type

[**DayView**](DayView.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

