import 'package:test/test.dart';
import 'package:hub_api/hub_api.dart';


/// tests for PlacesApi
void main() {
  final instance = HubApi().getPlacesApi();

  group(PlacesApi, () {
    // List places
    //
    //Future<BuiltList<Place>> placesGet() async
    test('test placesGet', () async {
      // TODO
    });

    // Delete a places item
    //
    //Future placesPlaceIdDelete(String placeId) async
    test('test placesPlaceIdDelete', () async {
      // TODO
    });

    // Get one places item
    //
    //Future<Place> placesPlaceIdGet(String placeId) async
    test('test placesPlaceIdGet', () async {
      // TODO
    });

    // Update a places item
    //
    //Future<Place> placesPlaceIdPatch(String placeId, { PlacesPostRequest placesPostRequest }) async
    test('test placesPlaceIdPatch', () async {
      // TODO
    });

    // Create a places item
    //
    //Future<Place> placesPost({ PlacesPostRequest placesPostRequest }) async
    test('test placesPost', () async {
      // TODO
    });

  });
}
