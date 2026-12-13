//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:hub_api/src/date_serializer.dart';
import 'package:hub_api/src/model/date.dart';

import 'package:hub_api/src/model/asset_ref.dart';
import 'package:hub_api/src/model/audience.dart';
import 'package:hub_api/src/model/cancel_display.dart';
import 'package:hub_api/src/model/cancel_input.dart';
import 'package:hub_api/src/model/clients_ack_post_request.dart';
import 'package:hub_api/src/model/day_section.dart';
import 'package:hub_api/src/model/day_view.dart';
import 'package:hub_api/src/model/error.dart';
import 'package:hub_api/src/model/event.dart';
import 'package:hub_api/src/model/event_detail.dart';
import 'package:hub_api/src/model/event_input.dart';
import 'package:hub_api/src/model/event_source.dart';
import 'package:hub_api/src/model/event_state.dart';
import 'package:hub_api/src/model/event_status.dart';
import 'package:hub_api/src/model/event_summary.dart';
import 'package:hub_api/src/model/move_input.dart';
import 'package:hub_api/src/model/nudge.dart';
import 'package:hub_api/src/model/nudge_status.dart';
import 'package:hub_api/src/model/nudges_post_request.dart';
import 'package:hub_api/src/model/part_of_day.dart';
import 'package:hub_api/src/model/people_post_request.dart';
import 'package:hub_api/src/model/person.dart';
import 'package:hub_api/src/model/place.dart';
import 'package:hub_api/src/model/places_post_request.dart';
import 'package:hub_api/src/model/role.dart';
import 'package:hub_api/src/model/show_to_mom.dart';

part 'serializers.g.dart';

@SerializersFor([
  AssetRef,
  Audience,
  CancelDisplay,
  CancelInput,
  ClientsAckPostRequest,
  DaySection,
  DayView,
  Error,
  Event,
  EventDetail,
  EventInput,
  EventSource,
  EventState,
  EventStatus,
  EventSummary,
  MoveInput,
  Nudge,
  NudgeStatus,
  NudgesPostRequest,
  PartOfDay,
  PeoplePostRequest,
  Person,
  Place,
  PlacesPostRequest,
  Role,
  ShowToMom,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DaySection)]),
        () => ListBuilder<DaySection>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Event)]),
        () => ListBuilder<Event>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(EventSummary)]),
        () => ListBuilder<EventSummary>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(EventDetail)]),
        () => MapBuilder<String, EventDetail>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Place)]),
        () => ListBuilder<Place>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Nudge)]),
        () => ListBuilder<Nudge>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Person)]),
        () => ListBuilder<Person>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(String)]),
        () => ListBuilder<String>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer())
    ).build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
