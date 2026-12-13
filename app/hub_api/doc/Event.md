# hub_api.model.Event

## Load the model package
```dart
import 'package:hub_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**source_** | [**EventSource**](EventSource.md) |  | 
**externalId** | **String** |  | [optional] 
**status** | [**EventStatus**](EventStatus.md) |  | 
**cancelDisplay** | [**CancelDisplay**](CancelDisplay.md) |  | [optional] 
**audience** | [**Audience**](Audience.md) |  | 
**title** | **String** |  | 
**start** | [**DateTime**](DateTime.md) | An instant in time, stored UTC, ISO-8601 with offset. | 
**end** | [**DateTime**](DateTime.md) | An instant in time, stored UTC, ISO-8601 with offset. | [optional] 
**getReadyAt** | [**DateTime**](DateTime.md) | An instant in time, stored UTC, ISO-8601 with offset. | [optional] 
**leaveAt** | [**DateTime**](DateTime.md) | An instant in time, stored UTC, ISO-8601 with offset. | [optional] 
**expectedReturnAt** | [**DateTime**](DateTime.md) | An instant in time, stored UTC, ISO-8601 with offset. | [optional] 
**driverId** | **String** | Reference to a Person by id. | [optional] 
**attendeeIds** | **BuiltList&lt;String&gt;** |  | [optional] [default to ListBuilder()]
**placeId** | **String** | Reference to a Place by id. | [optional] 
**reason** | **String** |  | [optional] 
**bring** | **BuiltList&lt;String&gt;** |  | [optional] 
**reassurance** | **String** |  | [optional] 
**photo** | [**AssetRef**](AssetRef.md) |  | [optional] 
**showToMom** | [**ShowToMom**](ShowToMom.md) |  | [optional] 
**confirmedBy** | **String** | Reference to a Person by id. | [optional] 
**confirmedAt** | [**DateTime**](DateTime.md) | An instant in time, stored UTC, ISO-8601 with offset. | [optional] 
**updatedAt** | [**DateTime**](DateTime.md) | An instant in time, stored UTC, ISO-8601 with offset. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


