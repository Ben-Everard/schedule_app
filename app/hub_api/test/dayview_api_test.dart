import 'package:test/test.dart';
import 'package:hub_api/hub_api.dart';


/// tests for DayviewApi
void main() {
  final instance = HubApi().getDayviewApi();

  group(DayviewApi, () {
    // Get the current DayView for Mom (audience-filtered, versioned)
    //
    //Future<DayView> dayviewGet({ String date }) async
    test('test dayviewGet', () async {
      // TODO
    });

  });
}
