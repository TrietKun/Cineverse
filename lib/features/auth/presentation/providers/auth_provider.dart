import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive/hive.dart';

import 'package:cineverse/features/auth/domain/entities/user_entity.dart';

// ---------------------------------------------------------------------------
// Auth State
// ---------------------------------------------------------------------------

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthState {
  final AuthStatus status;
  final User? user;
  final String? errorMessage;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.errorMessage,
  });

  const AuthState.initial() : this(status: AuthStatus.initial);
  const AuthState.loading() : this(status: AuthStatus.loading);
  const AuthState.authenticated(User user)
      : this(status: AuthStatus.authenticated, user: user);
  const AuthState.unauthenticated()
      : this(status: AuthStatus.unauthenticated);
  const AuthState.error(String message)
      : this(status: AuthStatus.error, errorMessage: message);

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isLoading => status == AuthStatus.loading;
  bool get isError => status == AuthStatus.error;
}

// ---------------------------------------------------------------------------
// Infrastructure Providers
// ---------------------------------------------------------------------------

final authBoxProvider = Provider<Box<dynamic>>((ref) {
  return Hive.box('auth');
});

final firebaseAuthProvider = Provider<fb.FirebaseAuth>((ref) {
  return fb.FirebaseAuth.instance;
});

final googleSignInProvider = Provider<GoogleSignIn>((ref) {
  return GoogleSignIn();
});

// ---------------------------------------------------------------------------
// Auth Notifier (Firebase-based)
// ---------------------------------------------------------------------------

class AuthNotifier extends StateNotifier<AuthState> {
  final fb.FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final Box<dynamic> _authBox;

  AuthNotifier({
    required fb.FirebaseAuth firebaseAuth,
    required GoogleSignIn googleSignIn,
    required Box<dynamic> authBox,
  })  : _firebaseAuth = firebaseAuth,
        _googleSignIn = googleSignIn,
        _authBox = authBox,
        super(const AuthState.initial());

  /// Check Firebase auth state on app startup.
  void checkAuthStatus() {
    final fbUser = _firebaseAuth.currentUser;
    if (fbUser != null) {
      state = AuthState.authenticated(_mapFirebaseUser(fbUser));
    } else {
      state = const AuthState.unauthenticated();
    }
  }

  /// Sign in with email and password.
  Future<void> login(String email, String password) async {
    state = const AuthState.loading();
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        state = AuthState.authenticated(_mapFirebaseUser(credential.user!));
      } else {
        state = const AuthState.error('Login failed. Please try again.');
      }
    } on fb.FirebaseAuthException catch (e) {
      state = AuthState.error(_mapFirebaseError(e));
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  /// Register with email and password.
  Future<void> register(String email, String password) async {
    state = const AuthState.loading();
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        state = AuthState.authenticated(_mapFirebaseUser(credential.user!));
      } else {
        state = const AuthState.error('Registration failed.');
      }
    } on fb.FirebaseAuthException catch (e) {
      state = AuthState.error(_mapFirebaseError(e));
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  /// Sign in with Google.
  Future<void> signInWithGoogle() async {
    state = const AuthState.loading();
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        // User cancelled
        state = const AuthState.unauthenticated();
        return;
      }

      final googleAuth = await googleUser.authentication;
      final credential = fb.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential =
          await _firebaseAuth.signInWithCredential(credential);
      if (userCredential.user != null) {
        state =
            AuthState.authenticated(_mapFirebaseUser(userCredential.user!));
      } else {
        state = const AuthState.error('Google sign-in failed.');
      }
    } on fb.FirebaseAuthException catch (e) {
      state = AuthState.error(_mapFirebaseError(e));
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  /// Continue as anonymous guest.
  Future<void> continueAsGuest() async {
    state = const AuthState.loading();
    try {
      final credential = await _firebaseAuth.signInAnonymously();
      if (credential.user != null) {
        state = AuthState.authenticated(
          User(
            id: credential.user!.uid.hashCode,
            name: 'Guest',
            username: 'guest',
            avatarUrl: null,
          ),
        );
      } else {
        state = const AuthState.unauthenticated();
      }
    } catch (e) {
      // If anonymous sign-in fails, just proceed as unauthenticated
      state = const AuthState.unauthenticated();
    }
  }

  /// Log out from Firebase + Google.
  Future<void> logout() async {
    state = const AuthState.loading();
    try {
      await _googleSignIn.signOut();
      await _firebaseAuth.signOut();
      await _authBox.clear();
    } catch (_) {
      // Logout should always succeed from user's perspective
    }
    state = const AuthState.unauthenticated();
  }

  /// Send password reset email. Returns true on success.
  Future<bool> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return true;
    } on fb.FirebaseAuthException catch (e) {
      state = AuthState.error(_mapFirebaseError(e));
      return false;
    } catch (e) {
      state = AuthState.error(e.toString());
      return false;
    }
  }

  /// Change password for currently logged-in user.
  Future<void> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    final user = _firebaseAuth.currentUser;
    if (user == null || user.email == null) {
      throw Exception('You must be logged in with email to change password.');
    }

    // Re-authenticate
    final credential = fb.EmailAuthProvider.credential(
      email: user.email!,
      password: currentPassword,
    );
    await user.reauthenticateWithCredential(credential);

    // Update password
    await user.updatePassword(newPassword);
  }

  /// Update display name.
  Future<void> updateDisplayName(String name) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return;
    await user.updateDisplayName(name);
    await user.reload();
    final refreshedUser = _firebaseAuth.currentUser;
    if (refreshedUser != null) {
      state = AuthState.authenticated(_mapFirebaseUser(refreshedUser));
    }
  }

  /// Delete account permanently.
  Future<void> deleteAccount(String password) async {
    final user = _firebaseAuth.currentUser;
    if (user == null || user.email == null) return;
    final credential = fb.EmailAuthProvider.credential(
      email: user.email!,
      password: password,
    );
    await user.reauthenticateWithCredential(credential);
    await user.delete();
    await _authBox.clear();
    state = const AuthState.unauthenticated();
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  User _mapFirebaseUser(fb.User fbUser) {
    return User(
      id: fbUser.uid.hashCode,
      name: fbUser.displayName ?? fbUser.email?.split('@').first ?? 'User',
      username: fbUser.email ?? fbUser.uid,
      avatarUrl: fbUser.photoURL,
    );
  }

  String _mapFirebaseError(fb.FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'invalid-credential':
        return 'Invalid email or password.';
      default:
        return e.message ?? 'Authentication failed. Please try again.';
    }
  }
}

// ---------------------------------------------------------------------------
// Public Providers
// ---------------------------------------------------------------------------

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    firebaseAuth: ref.watch(firebaseAuthProvider),
    googleSignIn: ref.watch(googleSignInProvider),
    authBox: ref.watch(authBoxProvider),
  );
});

final isLoggedInProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isAuthenticated;
});

final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authProvider).user;
});

// Keep for backward compatibility with other features
final authLocalDataSourceProvider = Provider<dynamic>((ref) => null);
