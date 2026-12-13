import 'package:test/test.dart';
import 'package:hub_api/hub_api.dart';


/// tests for EventsApi
void main() {
  final instance = HubApi().getEventsApi();

  group(EventsApi, () {
    // Cancel an event (hide, or show as moving to another day)
    //
    //Future<Event> eventsEventIdCancelPost(String eventId, { CancelInput cancelInput }) async
    test('test eventsEventIdCancelPost', () async {
      // TODO
    });

    // Confirm a pending event so Mom can see it
    //
    //Future<Event> eventsEventIdConfirmPost(String eventId) async
    test('test eventsEventIdConfirmPost', () async {
      // TODO
    });

    // Delete a events item
    //
    //Future eventsEventIdDelete(String eventId) async
    test('test eventsEventIdDelete', () async {
      // TODO
    });

    // Get one events item
    //
    //Future<Event> eventsEventIdGet(String eventId) async
    test('test eventsEventIdGet', () async {
      // TODO
    });

    // Move an event to a new time
    //
    //Future<Event> eventsEventIdMovePost(String eventId, { MoveInput moveInput }) async
    test('test eventsEventIdMovePost', () async {
      // TODO
    });

    // Update a events item
    //
    //Future<Event> eventsEventIdPatch(String eventId, { EventInput eventInput }) async
    test('test eventsEventIdPatch', () async {
      // TODO
    });

    // List events
    //
    //Future<BuiltList<Event>> eventsGet() async
    test('test eventsGet', () async {
      // TODO
    });

    // Create a events item
    //
    //Future<Event> eventsPost({ EventInput eventInput }) async
    test('test eventsPost', () async {
      // TODO
    });

  });
}
