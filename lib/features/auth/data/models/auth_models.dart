import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

// ---------------------------------------------------------------------------
// Request Token Response
// ---------------------------------------------------------------------------

@freezed
class RequestTokenResponse with _$RequestTokenResponse {
  const factory RequestTokenResponse({
    required bool success,
    @JsonKey(name: 'expires_at') required String expiresAt,
    @JsonKey(name: 'request_token') required String requestToken,
  }) = _RequestTokenResponse;

  factory RequestTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$RequestTokenResponseFromJson(json);
}

// ---------------------------------------------------------------------------
// Login Request Body
// ---------------------------------------------------------------------------

@freezed
class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    required String username,
    required String password,
    @JsonKey(name: 'request_token') required String requestToken,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

// ---------------------------------------------------------------------------
// Session Response
// ---------------------------------------------------------------------------

@freezed
class SessionResponse with _$SessionResponse {
  const factory SessionResponse({
    required bool success,
    @JsonKey(name: 'session_id') required String sessionId,
  }) = _SessionResponse;

  factory SessionResponse.fromJson(Map<String, dynamic> json) =>
      _$SessionResponseFromJson(json);
}

// ---------------------------------------------------------------------------
// Session Request Body (for creating and deleting sessions)
// ---------------------------------------------------------------------------

@freezed
class SessionRequest with _$SessionRequest {
  const factory SessionRequest({
    @JsonKey(name: 'request_token') required String requestToken,
  }) = _SessionRequest;

  factory SessionRequest.fromJson(Map<String, dynamic> json) =>
      _$SessionRequestFromJson(json);
}

@freezed
class DeleteSessionRequest with _$DeleteSessionRequest {
  const factory DeleteSessionRequest({
    @JsonKey(name: 'session_id') required String sessionId,
  }) = _DeleteSessionRequest;

  factory DeleteSessionRequest.fromJson(Map<String, dynamic> json) =>
      _$DeleteSessionRequestFromJson(json);
}

// ---------------------------------------------------------------------------
// Account Response
// ---------------------------------------------------------------------------

@freezed
class GravatarAvatar with _$GravatarAvatar {
  const factory GravatarAvatar({
    required String hash,
  }) = _GravatarAvatar;

  factory GravatarAvatar.fromJson(Map<String, dynamic> json) =>
      _$GravatarAvatarFromJson(json);
}

@freezed
class TmdbAvatar with _$TmdbAvatar {
  const factory TmdbAvatar({
    @JsonKey(name: 'avatar_path') String? avatarPath,
  }) = _TmdbAvatar;

  factory TmdbAvatar.fromJson(Map<String, dynamic> json) =>
      _$TmdbAvatarFromJson(json);
}

@freezed
class AccountAvatar with _$AccountAvatar {
  const factory AccountAvatar({
    required GravatarAvatar gravatar,
    required TmdbAvatar tmdb,
  }) = _AccountAvatar;

  factory AccountAvatar.fromJson(Map<String, dynamic> json) =>
      _$AccountAvatarFromJson(json);
}

@freezed
class AccountResponse with _$AccountResponse {
  const factory AccountResponse({
    required int id,
    @Default('') String name,
    required String username,
    required AccountAvatar avatar,
  }) = _AccountResponse;

  factory AccountResponse.fromJson(Map<String, dynamic> json) =>
      _$AccountResponseFromJson(json);
}

// ---------------------------------------------------------------------------
// Guest Session Response
// ---------------------------------------------------------------------------

@freezed
class GuestSessionResponse with _$GuestSessionResponse {
  const factory GuestSessionResponse({
    required bool success,
    @JsonKey(name: 'guest_session_id') required String guestSessionId,
    @JsonKey(name: 'expires_at') required String expiresAt,
  }) = _GuestSessionResponse;

  factory GuestSessionResponse.fromJson(Map<String, dynamic> json) =>
      _$GuestSessionResponseFromJson(json);
}
