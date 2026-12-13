import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Local gate for Dad's controls.
///
/// This protects the *app UI* on each device: it keeps Mom and casual taps out
/// of the approval/cancel controls. It is NOT hub-side security — anything on
/// the Tailscale network can still reach the hub API directly. Real API auth is
/// a separate, later hardening step.
///
/// Two pieces of state, both in Keystore-backed secure storage (never the repo):
///   - a salted PIN hash (so the PIN is never stored in plaintext)
///   - a per-device "this is Mom's phone" flag (hides the controls entrance)
class PinStore {
  PinStore(this._storage);

  final FlutterSecureStorage _storage;

  static const _saltKey = 'dad_pin_salt';
  static const _hashKey = 'dad_pin_hash';
  static const _momDeviceKey = 'is_mom_device';

  Future<bool> isPinSet() async =>
      (await _storage.read(key: _hashKey)) != null;

  /// Set (or replace) the PIN. Generates a fresh random salt each time.
  Future<void> setPin(String pin) async {
    final salt = _newSalt();
    await _storage.write(key: _saltKey, value: salt);
    await _storage.write(key: _hashKey, value: _hash(pin, salt));
  }

  Future<bool> verify(String pin) async {
    final salt = await _storage.read(key: _saltKey);
    final hash = await _storage.read(key: _hashKey);
    if (salt == null || hash == null) return false;
    return _constantTimeEquals(_hash(pin, salt), hash);
  }

  /// Whether this install is Mom's phone (controls entrance hidden).
  Future<bool> isMomDevice() async =>
      (await _storage.read(key: _momDeviceKey)) == 'true';

  Future<void> setMomDevice(bool value) async =>
      _storage.write(key: _momDeviceKey, value: value ? 'true' : 'false');

  String _hash(String pin, String salt) =>
      sha256.convert(utf8.encode('$salt:$pin')).toString();

  String _newSalt() {
    final rnd = Random.secure();
    final bytes = List<int>.generate(16, (_) => rnd.nextInt(256));
    return base64Url.encode(bytes);
  }

  /// Avoid leaking match timing. Both inputs are fixed-length hex here, but
  /// keep it constant-time regardless.
  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}

final pinStoreProvider = Provider<PinStore>((ref) {
  return PinStore(
    const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    ),
  );
});

/// Is this device Mom's phone? Drives whether the Today screen shows the
/// discreet controls entrance at all. Defaults to hiding while unknown, so a
/// marked Mom phone never flashes the gear on launch.
final isMomDeviceProvider = FutureProvider<bool>((ref) async {
  return ref.watch(pinStoreProvider).isMomDevice();
});
