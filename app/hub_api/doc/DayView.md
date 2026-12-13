# hub_api.model.DayView

## Load the model package
```dart
import 'package:hub_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**date** | **String** | A calendar date (local to the house timezone), YYYY-MM-DD. | 
**version** | **int** |  | 
**generatedAt** | [**DateTime**](DateTime.md) | An instant in time, stored UTC, ISO-8601 with offset. | 
**dayName** | **String** |  | 
**dateLabel** | **String** |  | 
**partOfDay** | [**PartOfDay**](PartOfDay.md) |  | 
**now** | [**EventSummary**](EventSummary.md) |  | [optional] 
**next** | [**EventSummary**](EventSummary.md) |  | [optional] 
**sections** | [**BuiltList&lt;DaySection&gt;**](DaySection.md) |  | 
**details** | [**BuiltMap&lt;String, EventDetail&gt;**](EventDetail.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


