# hub_api.api.EventsApi

## Load the API package
```dart
import 'package:hub_api/api.dart';
```

All URIs are relative to *http://hub.local:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**eventsEventIdCancelPost**](EventsApi.md#eventseventidcancelpost) | **POST** /events/{eventId}/cancel | Cancel an event (hide, or show as moving to another day)
[**eventsEventIdConfirmPost**](EventsApi.md#eventseventidconfirmpost) | **POST** /events/{eventId}/confirm | Confirm a pending event so Mom can see it
[**eventsEventIdDelete**](EventsApi.md#eventseventiddelete) | **DELETE** /events/{eventId} | Delete a events item
[**eventsEventIdGet**](EventsApi.md#eventseventidget) | **GET** /events/{eventId} | Get one events item
[**eventsEventIdMovePost**](EventsApi.md#eventseventidmovepost) | **POST** /events/{eventId}/move | Move an event to a new time
[**eventsEventIdPatch**](EventsApi.md#eventseventidpatch) | **PATCH** /events/{eventId} | Update a events item
[**eventsGet**](EventsApi.md#eventsget) | **GET** /events | List events
[**eventsPost**](EventsApi.md#eventspost) | **POST** /events | Create a events item


# **eventsEventIdCancelPost**
> Event eventsEventIdCancelPost(eventId, cancelInput)

Cancel an event (hide, or show as moving to another day)

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getEventsApi();
final String eventId = eventId_example; // String | 
final CancelInput cancelInput = ; // CancelInput | 

try {
    final response = api.eventsEventIdCancelPost(eventId, cancelInput);
    print(response);
} on DioException catch (e) {
    print('Exception when calling EventsApi->eventsEventIdCancelPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **eventId** | **String**|  | 
 **cancelInput** | [**CancelInput**](CancelInput.md)|  | [optional] 

### Return type

[**Event**](Event.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **eventsEventIdConfirmPost**
> Event eventsEventIdConfirmPost(eventId)

Confirm a pending event so Mom can see it

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getEventsApi();
final String eventId = eventId_example; // String | 

try {
    final response = api.eventsEventIdConfirmPost(eventId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling EventsApi->eventsEventIdConfirmPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **eventId** | **String**|  | 

### Return type

[**Event**](Event.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **eventsEventIdDelete**
> eventsEventIdDelete(eventId)

Delete a events item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getEventsApi();
final String eventId = eventId_example; // String | 

try {
    api.eventsEventIdDelete(eventId);
} on DioException catch (e) {
    print('Exception when calling EventsApi->eventsEventIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **eventId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **eventsEventIdGet**
> Event eventsEventIdGet(eventId)

Get one events item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getEventsApi();
final String eventId = eventId_example; // String | 

try {
    final response = api.eventsEventIdGet(eventId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling EventsApi->eventsEventIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **eventId** | **String**|  | 

### Return type

[**Event**](Event.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **eventsEventIdMovePost**
> Event eventsEventIdMovePost(eventId, moveInput)

Move an event to a new time

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getEventsApi();
final String eventId = eventId_example; // String | 
final MoveInput moveInput = ; // MoveInput | 

try {
    final response = api.eventsEventIdMovePost(eventId, moveInput);
    print(response);
} on DioException catch (e) {
    print('Exception when calling EventsApi->eventsEventIdMovePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **eventId** | **String**|  | 
 **moveInput** | [**MoveInput**](MoveInput.md)|  | [optional] 

### Return type

[**Event**](Event.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **eventsEventIdPatch**
> Event eventsEventIdPatch(eventId, eventInput)

Update a events item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getEventsApi();
final String eventId = eventId_example; // String | 
final EventInput eventInput = ; // EventInput | 

try {
    final response = api.eventsEventIdPatch(eventId, eventInput);
    print(response);
} on DioException catch (e) {
    print('Exception when calling EventsApi->eventsEventIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **eventId** | **String**|  | 
 **eventInput** | [**EventInput**](EventInput.md)|  | [optional] 

### Return type

[**Event**](Event.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **eventsGet**
> BuiltList<Event> eventsGet()

List events

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getEventsApi();

try {
    final response = api.eventsGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling EventsApi->eventsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;Event&gt;**](Event.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **eventsPost**
> Event eventsPost(eventInput)

Create a events item

### Example
```dart
import 'package:hub_api/api.dart';

final api = HubApi().getEventsApi();
final EventInput eventInput = ; // EventInput | 

try {
    final response = api.eventsPost(eventInput);
    print(response);
} on DioException catch (e) {
    print('Exception when calling EventsApi->eventsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **eventInput** | [**EventInput**](EventInput.md)|  | [optional] 

### Return type

[**Event**](Event.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

