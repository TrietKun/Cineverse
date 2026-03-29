import 'dart:convert';

import 'package:hive/hive.dart';

import 'package:cineverse/features/auth/data/models/auth_models.dart';

/// Keys used inside the Hive `auth` box.
class _Keys {
  static const String sessionId = 'session_id';
  static const String guestSessionId = 'guest_session_id';
  static const String accountData = 'account_data';
  static const String isGuest = 'is_guest';
}

/// Local persistence layer for authentication data.
///
/// Uses a Hive box named `auth` to store the session ID and
/// serialized account information.
class AuthLocalDataSource {
  final Box<dynamic> _box;

  AuthLocalDataSource(this._box);

  // ---------------------------------------------------------------------------
  // Session
  // ---------------------------------------------------------------------------

  /// Persist the session ID returned by TMDb after a successful login.
  Future<void> saveSessionId(String sessionId) async {
    await _box.put(_Keys.sessionId, sessionId);
    await _box.put(_Keys.isGuest, false);
  }

  /// Retrieve the stored session ID, or `null` if none exists.
  String? getSessionId() {
    return _box.get(_Keys.sessionId) as String?;
  }

  /// Remove the stored session ID (called on logout).
  Future<void> deleteSessionId() async {
    await _box.delete(_Keys.sessionId);
  }

  // ---------------------------------------------------------------------------
  // Guest Session
  // ---------------------------------------------------------------------------

  /// Persist a guest session ID.
  Future<void> saveGuestSessionId(String guestSessionId) async {
    await _box.put(_Keys.guestSessionId, guestSessionId);
    await _box.put(_Keys.isGuest, true);
  }

  /// Retrieve the stored guest session ID, or `null` if none exists.
  String? getGuestSessionId() {
    return _box.get(_Keys.guestSessionId) as String?;
  }

  /// Remove the stored guest session ID.
  Future<void> deleteGuestSessionId() async {
    await _box.delete(_Keys.guestSessionId);
  }

  // ---------------------------------------------------------------------------
  // Account
  // ---------------------------------------------------------------------------

  /// Persist the account details as a JSON-encoded string.
  Future<void> saveAccount(AccountResponse account) async {
    final jsonString = jsonEncode(account.toJson());
    await _box.put(_Keys.accountData, jsonString);
  }

  /// Retrieve the stored account details, or `null` if none exist.
  AccountResponse? getAccount() {
    final jsonString = _box.get(_Keys.accountData) as String?;
    if (jsonString == null) return null;
    final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
    return AccountResponse.fromJson(jsonMap);
  }

  /// Remove the stored account details (called on logout).
  Future<void> deleteAccount() async {
    await _box.delete(_Keys.accountData);
  }

  // ---------------------------------------------------------------------------
  // Auth Status
  // ---------------------------------------------------------------------------

  /// Whether the user has an active session (regular or guest).
  bool isLoggedIn() {
    return getSessionId() != null || getGuestSessionId() != null;
  }

  /// Whether the current session is a guest session.
  bool isGuest() {
    return _box.get(_Keys.isGuest, defaultValue: false) as bool;
  }

  /// Clear all auth-related data from local storage.
  Future<void> clearAll() async {
    await _box.clear();
  }
}
