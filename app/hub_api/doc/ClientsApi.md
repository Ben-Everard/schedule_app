# hub_api.api.ClientsApi

## Load the API package
```dart
import 'package:hub_api/api.dart';
```

All URIs are relative to *http://hub.local:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**clientsAckPost**](ClientsApi.md#clientsackpost) | **POST** /clients/ack | A client reports the DayView version it has rendered


# **clientsAckPost**
> clientsAckPost(clientsAckPostRequest)

A client reports the DayView version it has rendered

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getClientsApi();
final ClientsAckPostRequest clientsAckPostRequest = ; // ClientsAckPostRequest | 

try {
    api.clientsAckPost(clientsAckPostRequest);
} on DioException catch (e) {
    print('Exception when calling ClientsApi->clientsAckPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **clientsAckPostRequest** | [**ClientsAckPostRequest**](ClientsAckPostRequest.md)|  | [optional] 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

