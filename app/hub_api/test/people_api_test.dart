import 'package:test/test.dart';
import 'package:hub_api/hub_api.dart';


/// tests for PeopleApi
void main() {
  final instance = HubApi().getPeopleApi();

  group(PeopleApi, () {
    // List people
    //
    //Future<BuiltList<Person>> peopleGet() async
    test('test peopleGet', () async {
      // TODO
    });

    // Delete a people item
    //
    //Future peoplePersonIdDelete(String personId) async
    test('test peoplePersonIdDelete', () async {
      // TODO
    });

    // Get one people item
    //
    //Future<Person> peoplePersonIdGet(String personId) async
    test('test peoplePersonIdGet', () async {
      // TODO
    });

    // Update a people item
    //
    //Future<Person> peoplePersonIdPatch(String personId, { PeoplePostRequest peoplePostRequest }) async
    test('test peoplePersonIdPatch', () async {
      // TODO
    });

    // Create a people item
    //
    //Future<Person> peoplePost({ PeoplePostRequest peoplePostRequest }) async
    test('test peoplePost', () async {
      // TODO
    });

  });
}
