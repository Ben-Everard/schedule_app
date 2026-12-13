import 'package:test/test.dart';
import 'package:hub_api/hub_api.dart';


/// tests for ClientsApi
void main() {
  final instance = HubApi().getClientsApi();

  group(ClientsApi, () {
    // A client reports the DayView version it has rendered
    //
    //Future clientsAckPost({ ClientsAckPostRequest clientsAckPostRequest }) async
    test('test clientsAckPost', () async {
      // TODO
    });

  });
}
