import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';

final userProvider = AsyncNotifierProvider<UserProvider, UserModel?>(
  UserProvider.new,
);

class UserProvider extends AsyncNotifier<UserModel?> {
  static const String _usersKey = 'saved_users';
  static const String _userKey = 'user_data';
  static const String _sessionKey = 'user_session_active';
  static const String _activeUserKey = 'active_user_id';

  @override
  Future<UserModel?> build() async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _readSavedUsers(prefs);

    final isLoggedIn = prefs.getBool(_sessionKey) ?? true;
    if (!isLoggedIn) return null;

    final activeUserId = prefs.getString(_activeUserKey);

    // Restore the active account.
    if (activeUserId != null) {
      for (final user in users) {
        if (user.id == activeUserId) return user;
      }
    }

    // Compatibility with the old single-account storage.
    if (users.isNotEmpty && activeUserId == null) {
      final oldUserData = prefs.getString(_userKey);

      if (oldUserData != null) {
        try {
          final oldUser = UserModel.fromJson(
            jsonDecode(oldUserData) as Map<String, dynamic>,
          );

          await prefs.setString(_activeUserKey, oldUser.id);
          return oldUser;
        } catch (e) {
          debugPrint('Error restoring old user: $e');
        }
      }
    }

    return null;
  }

  Future<List<UserModel>> _readSavedUsers(SharedPreferences prefs) async {
    final savedData = prefs.getStringList(_usersKey);

    if (savedData != null) {
      final users = <UserModel>[];

      for (final item in savedData) {
        try {
          users.add(
            UserModel.fromJson(jsonDecode(item) as Map<String, dynamic>),
          );
        } catch (e) {
          debugPrint('Error reading saved account: $e');
        }
      }

      return users;
    }

    // Migrate the previously saved single account.
    final oldData = prefs.getString(_userKey);

    if (oldData != null) {
      try {
        final oldUser = UserModel.fromJson(
          jsonDecode(oldData) as Map<String, dynamic>,
        );

        await prefs.setStringList(_usersKey, [jsonEncode(oldUser.toJson())]);

        return [oldUser];
      } catch (e) {
        debugPrint('Error migrating old account: $e');
      }
    }

    return [];
  }

  Future<void> _saveUsers(
    SharedPreferences prefs,
    List<UserModel> users,
  ) async {
    await prefs.setStringList(
      _usersKey,
      users.map((user) => jsonEncode(user.toJson())).toList(),
    );
  }

  // Return all accounts saved on this device.
  Future<List<UserModel>> getSavedUsers() async {
    final prefs = await SharedPreferences.getInstance();
    return _readSavedUsers(prefs);
  }

  // Create a new account or update an existing account with the same ID.
  Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _readSavedUsers(prefs);

    final index = users.indexWhere((item) => item.id == user.id);

    if (index == -1) {
      users.add(user);
    } else {
      users[index] = user;
    }

    await _saveUsers(prefs, users);

    await prefs.setString(_activeUserKey, user.id);
    await prefs.setBool(_sessionKey, true);

    state = AsyncData(user);
  }

  // Login using the selected saved account.
  Future<bool> loginUser(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _readSavedUsers(prefs);

    UserModel? selectedUser;

    for (final user in users) {
      if (user.id == userId) {
        selectedUser = user;
        break;
      }
    }

    if (selectedUser == null) return false;

    await prefs.setString(_activeUserKey, selectedUser.id);
    await prefs.setBool(_sessionKey, true);

    state = AsyncData(selectedUser);

    return true;
  }

  Future<bool> hasSavedUser() async {
    final users = await getSavedUsers();
    return users.isNotEmpty;
  }

  // Logout without deleting any saved account.
  Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(_sessionKey, false);
    await prefs.remove(_activeUserKey);

    state = const AsyncData(null);
  }
}
