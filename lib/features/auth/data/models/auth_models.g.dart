// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RequestTokenResponseImpl _$$RequestTokenResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$RequestTokenResponseImpl(
      success: json['success'] as bool,
      expiresAt: json['expires_at'] as String,
      requestToken: json['request_token'] as String,
    );

Map<String, dynamic> _$$RequestTokenResponseImplToJson(
        _$RequestTokenResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'expires_at': instance.expiresAt,
      'request_token': instance.requestToken,
    };

_$LoginRequestImpl _$$LoginRequestImplFromJson(Map<String, dynamic> json) =>
    _$LoginRequestImpl(
      username: json['username'] as String,
      password: json['password'] as String,
      requestToken: json['request_token'] as String,
    );

Map<String, dynamic> _$$LoginRequestImplToJson(_$LoginRequestImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'request_token': instance.requestToken,
    };

_$SessionResponseImpl _$$SessionResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SessionResponseImpl(
      success: json['success'] as bool,
      sessionId: json['session_id'] as String,
    );

Map<String, dynamic> _$$SessionResponseImplToJson(
        _$SessionResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'session_id': instance.sessionId,
    };

_$SessionRequestImpl _$$SessionRequestImplFromJson(Map<String, dynamic> json) =>
    _$SessionRequestImpl(
      requestToken: json['request_token'] as String,
    );

Map<String, dynamic> _$$SessionRequestImplToJson(
        _$SessionRequestImpl instance) =>
    <String, dynamic>{
      'request_token': instance.requestToken,
    };

_$DeleteSessionRequestImpl _$$DeleteSessionRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$DeleteSessionRequestImpl(
      sessionId: json['session_id'] as String,
    );

Map<String, dynamic> _$$DeleteSessionRequestImplToJson(
        _$DeleteSessionRequestImpl instance) =>
    <String, dynamic>{
      'session_id': instance.sessionId,
    };

_$GravatarAvatarImpl _$$GravatarAvatarImplFromJson(Map<String, dynamic> json) =>
    _$GravatarAvatarImpl(
      hash: json['hash'] as String,
    );

Map<String, dynamic> _$$GravatarAvatarImplToJson(
        _$GravatarAvatarImpl instance) =>
    <String, dynamic>{
      'hash': instance.hash,
    };

_$TmdbAvatarImpl _$$TmdbAvatarImplFromJson(Map<String, dynamic> json) =>
    _$TmdbAvatarImpl(
      avatarPath: json['avatar_path'] as String?,
    );

Map<String, dynamic> _$$TmdbAvatarImplToJson(_$TmdbAvatarImpl instance) =>
    <String, dynamic>{
      'avatar_path': instance.avatarPath,
    };

_$AccountAvatarImpl _$$AccountAvatarImplFromJson(Map<String, dynamic> json) =>
    _$AccountAvatarImpl(
      gravatar:
          GravatarAvatar.fromJson(json['gravatar'] as Map<String, dynamic>),
      tmdb: TmdbAvatar.fromJson(json['tmdb'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AccountAvatarImplToJson(_$AccountAvatarImpl instance) =>
    <String, dynamic>{
      'gravatar': instance.gravatar,
      'tmdb': instance.tmdb,
    };

_$AccountResponseImpl _$$AccountResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$AccountResponseImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      username: json['username'] as String,
      avatar: AccountAvatar.fromJson(json['avatar'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AccountResponseImplToJson(
        _$AccountResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'username': instance.username,
      'avatar': instance.avatar,
    };

_$GuestSessionResponseImpl _$$GuestSessionResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$GuestSessionResponseImpl(
      success: json['success'] as bool,
      guestSessionId: json['guest_session_id'] as String,
      expiresAt: json['expires_at'] as String,
    );

Map<String, dynamic> _$$GuestSessionResponseImplToJson(
        _$GuestSessionResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'guest_session_id': instance.guestSessionId,
      'expires_at': instance.expiresAt,
    };
