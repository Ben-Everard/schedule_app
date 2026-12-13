import 'package:test/test.dart';
import 'package:hub_api/hub_api.dart';


/// tests for NudgesApi
void main() {
  final instance = HubApi().getNudgesApi();

  group(NudgesApi, () {
    // List nudges
    //
    //Future<BuiltList<Nudge>> nudgesGet() async
    test('test nudgesGet', () async {
      // TODO
    });

    // Delete a nudges item
    //
    //Future nudgesNudgeIdDelete(String nudgeId) async
    test('test nudgesNudgeIdDelete', () async {
      // TODO
    });

    // Mark a nudge done
    //
    //Future<Nudge> nudgesNudgeIdDonePost(String nudgeId) async
    test('test nudgesNudgeIdDonePost', () async {
      // TODO
    });

    // Get one nudges item
    //
    //Future<Nudge> nudgesNudgeIdGet(String nudgeId) async
    test('test nudgesNudgeIdGet', () async {
      // TODO
    });

    // Snooze a nudge
    //
    //Future<Nudge> nudgesNudgeIdLaterPost(String nudgeId) async
    test('test nudgesNudgeIdLaterPost', () async {
      // TODO
    });

    // Update a nudges item
    //
    //Future<Nudge> nudgesNudgeIdPatch(String nudgeId, { NudgesPostRequest nudgesPostRequest }) async
    test('test nudgesNudgeIdPatch', () async {
      // TODO
    });

    // Create a nudges item
    //
    //Future<Nudge> nudgesPost({ NudgesPostRequest nudgesPostRequest }) async
    test('test nudgesPost', () async {
      // TODO
    });

  });
}
