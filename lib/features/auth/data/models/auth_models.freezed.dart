// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RequestTokenResponse _$RequestTokenResponseFromJson(Map<String, dynamic> json) {
  return _RequestTokenResponse.fromJson(json);
}

/// @nodoc
mixin _$RequestTokenResponse {
  bool get success => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  String get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'request_token')
  String get requestToken => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RequestTokenResponseCopyWith<RequestTokenResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RequestTokenResponseCopyWith<$Res> {
  factory $RequestTokenResponseCopyWith(RequestTokenResponse value,
          $Res Function(RequestTokenResponse) then) =
      _$RequestTokenResponseCopyWithImpl<$Res, RequestTokenResponse>;
  @useResult
  $Res call(
      {bool success,
      @JsonKey(name: 'expires_at') String expiresAt,
      @JsonKey(name: 'request_token') String requestToken});
}

/// @nodoc
class _$RequestTokenResponseCopyWithImpl<$Res,
        $Val extends RequestTokenResponse>
    implements $RequestTokenResponseCopyWith<$Res> {
  _$RequestTokenResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? expiresAt = null,
    Object? requestToken = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String,
      requestToken: null == requestToken
          ? _value.requestToken
          : requestToken // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RequestTokenResponseImplCopyWith<$Res>
    implements $RequestTokenResponseCopyWith<$Res> {
  factory _$$RequestTokenResponseImplCopyWith(_$RequestTokenResponseImpl value,
          $Res Function(_$RequestTokenResponseImpl) then) =
      __$$RequestTokenResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      @JsonKey(name: 'expires_at') String expiresAt,
      @JsonKey(name: 'request_token') String requestToken});
}

/// @nodoc
class __$$RequestTokenResponseImplCopyWithImpl<$Res>
    extends _$RequestTokenResponseCopyWithImpl<$Res, _$RequestTokenResponseImpl>
    implements _$$RequestTokenResponseImplCopyWith<$Res> {
  __$$RequestTokenResponseImplCopyWithImpl(_$RequestTokenResponseImpl _value,
      $Res Function(_$RequestTokenResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? expiresAt = null,
    Object? requestToken = null,
  }) {
    return _then(_$RequestTokenResponseImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String,
      requestToken: null == requestToken
          ? _value.requestToken
          : requestToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RequestTokenResponseImpl implements _RequestTokenResponse {
  const _$RequestTokenResponseImpl(
      {required this.success,
      @JsonKey(name: 'expires_at') required this.expiresAt,
      @JsonKey(name: 'request_token') required this.requestToken});

  factory _$RequestTokenResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$RequestTokenResponseImplFromJson(json);

  @override
  final bool success;
  @override
  @JsonKey(name: 'expires_at')
  final String expiresAt;
  @override
  @JsonKey(name: 'request_token')
  final String requestToken;

  @override
  String toString() {
    return 'RequestTokenResponse(success: $success, expiresAt: $expiresAt, requestToken: $requestToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestTokenResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.requestToken, requestToken) ||
                other.requestToken == requestToken));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, success, expiresAt, requestToken);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RequestTokenResponseImplCopyWith<_$RequestTokenResponseImpl>
      get copyWith =>
          __$$RequestTokenResponseImplCopyWithImpl<_$RequestTokenResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RequestTokenResponseImplToJson(
      this,
    );
  }
}

abstract class _RequestTokenResponse implements RequestTokenResponse {
  const factory _RequestTokenResponse(
          {required final bool success,
          @JsonKey(name: 'expires_at') required final String expiresAt,
          @JsonKey(name: 'request_token') required final String requestToken}) =
      _$RequestTokenResponseImpl;

  factory _RequestTokenResponse.fromJson(Map<String, dynamic> json) =
      _$RequestTokenResponseImpl.fromJson;

  @override
  bool get success;
  @override
  @JsonKey(name: 'expires_at')
  String get expiresAt;
  @override
  @JsonKey(name: 'request_token')
  String get requestToken;
  @override
  @JsonKey(ignore: true)
  _$$RequestTokenResponseImplCopyWith<_$RequestTokenResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) {
  return _LoginRequest.fromJson(json);
}

/// @nodoc
mixin _$LoginRequest {
  String get username => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  @JsonKey(name: 'request_token')
  String get requestToken => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginRequestCopyWith<LoginRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginRequestCopyWith<$Res> {
  factory $LoginRequestCopyWith(
          LoginRequest value, $Res Function(LoginRequest) then) =
      _$LoginRequestCopyWithImpl<$Res, LoginRequest>;
  @useResult
  $Res call(
      {String username,
      String password,
      @JsonKey(name: 'request_token') String requestToken});
}

/// @nodoc
class _$LoginRequestCopyWithImpl<$Res, $Val extends LoginRequest>
    implements $LoginRequestCopyWith<$Res> {
  _$LoginRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? password = null,
    Object? requestToken = null,
  }) {
    return _then(_value.copyWith(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      requestToken: null == requestToken
          ? _value.requestToken
          : requestToken // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginRequestImplCopyWith<$Res>
    implements $LoginRequestCopyWith<$Res> {
  factory _$$LoginRequestImplCopyWith(
          _$LoginRequestImpl value, $Res Function(_$LoginRequestImpl) then) =
      __$$LoginRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String username,
      String password,
      @JsonKey(name: 'request_token') String requestToken});
}

/// @nodoc
class __$$LoginRequestImplCopyWithImpl<$Res>
    extends _$LoginRequestCopyWithImpl<$Res, _$LoginRequestImpl>
    implements _$$LoginRequestImplCopyWith<$Res> {
  __$$LoginRequestImplCopyWithImpl(
      _$LoginRequestImpl _value, $Res Function(_$LoginRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? password = null,
    Object? requestToken = null,
  }) {
    return _then(_$LoginRequestImpl(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      requestToken: null == requestToken
          ? _value.requestToken
          : requestToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginRequestImpl implements _LoginRequest {
  const _$LoginRequestImpl(
      {required this.username,
      required this.password,
      @JsonKey(name: 'request_token') required this.requestToken});

  factory _$LoginRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginRequestImplFromJson(json);

  @override
  final String username;
  @override
  final String password;
  @override
  @JsonKey(name: 'request_token')
  final String requestToken;

  @override
  String toString() {
    return 'LoginRequest(username: $username, password: $password, requestToken: $requestToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginRequestImpl &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.requestToken, requestToken) ||
                other.requestToken == requestToken));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, username, password, requestToken);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      __$$LoginRequestImplCopyWithImpl<_$LoginRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginRequestImplToJson(
      this,
    );
  }
}

abstract class _LoginRequest implements LoginRequest {
  const factory _LoginRequest(
          {required final String username,
          required final String password,
          @JsonKey(name: 'request_token') required final String requestToken}) =
      _$LoginRequestImpl;

  factory _LoginRequest.fromJson(Map<String, dynamic> json) =
      _$LoginRequestImpl.fromJson;

  @override
  String get username;
  @override
  String get password;
  @override
  @JsonKey(name: 'request_token')
  String get requestToken;
  @override
  @JsonKey(ignore: true)
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SessionResponse _$SessionResponseFromJson(Map<String, dynamic> json) {
  return _SessionResponse.fromJson(json);
}

/// @nodoc
mixin _$SessionResponse {
  bool get success => throw _privateConstructorUsedError;
  @JsonKey(name: 'session_id')
  String get sessionId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SessionResponseCopyWith<SessionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionResponseCopyWith<$Res> {
  factory $SessionResponseCopyWith(
          SessionResponse value, $Res Function(SessionResponse) then) =
      _$SessionResponseCopyWithImpl<$Res, SessionResponse>;
  @useResult
  $Res call({bool success, @JsonKey(name: 'session_id') String sessionId});
}

/// @nodoc
class _$SessionResponseCopyWithImpl<$Res, $Val extends SessionResponse>
    implements $SessionResponseCopyWith<$Res> {
  _$SessionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? sessionId = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      sessionId: null == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SessionResponseImplCopyWith<$Res>
    implements $SessionResponseCopyWith<$Res> {
  factory _$$SessionResponseImplCopyWith(_$SessionResponseImpl value,
          $Res Function(_$SessionResponseImpl) then) =
      __$$SessionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool success, @JsonKey(name: 'session_id') String sessionId});
}

/// @nodoc
class __$$SessionResponseImplCopyWithImpl<$Res>
    extends _$SessionResponseCopyWithImpl<$Res, _$SessionResponseImpl>
    implements _$$SessionResponseImplCopyWith<$Res> {
  __$$SessionResponseImplCopyWithImpl(
      _$SessionResponseImpl _value, $Res Function(_$SessionResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? sessionId = null,
  }) {
    return _then(_$SessionResponseImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      sessionId: null == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionResponseImpl implements _SessionResponse {
  const _$SessionResponseImpl(
      {required this.success,
      @JsonKey(name: 'session_id') required this.sessionId});

  factory _$SessionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionResponseImplFromJson(json);

  @override
  final bool success;
  @override
  @JsonKey(name: 'session_id')
  final String sessionId;

  @override
  String toString() {
    return 'SessionResponse(success: $success, sessionId: $sessionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, sessionId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionResponseImplCopyWith<_$SessionResponseImpl> get copyWith =>
      __$$SessionResponseImplCopyWithImpl<_$SessionResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionResponseImplToJson(
      this,
    );
  }
}

abstract class _SessionResponse implements SessionResponse {
  const factory _SessionResponse(
          {required final bool success,
          @JsonKey(name: 'session_id') required final String sessionId}) =
      _$SessionResponseImpl;

  factory _SessionResponse.fromJson(Map<String, dynamic> json) =
      _$SessionResponseImpl.fromJson;

  @override
  bool get success;
  @override
  @JsonKey(name: 'session_id')
  String get sessionId;
  @override
  @JsonKey(ignore: true)
  _$$SessionResponseImplCopyWith<_$SessionResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SessionRequest _$SessionRequestFromJson(Map<String, dynamic> json) {
  return _SessionRequest.fromJson(json);
}

/// @nodoc
mixin _$SessionRequest {
  @JsonKey(name: 'request_token')
  String get requestToken => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SessionRequestCopyWith<SessionRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionRequestCopyWith<$Res> {
  factory $SessionRequestCopyWith(
          SessionRequest value, $Res Function(SessionRequest) then) =
      _$SessionRequestCopyWithImpl<$Res, SessionRequest>;
  @useResult
  $Res call({@JsonKey(name: 'request_token') String requestToken});
}

/// @nodoc
class _$SessionRequestCopyWithImpl<$Res, $Val extends SessionRequest>
    implements $SessionRequestCopyWith<$Res> {
  _$SessionRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestToken = null,
  }) {
    return _then(_value.copyWith(
      requestToken: null == requestToken
          ? _value.requestToken
          : requestToken // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SessionRequestImplCopyWith<$Res>
    implements $SessionRequestCopyWith<$Res> {
  factory _$$SessionRequestImplCopyWith(_$SessionRequestImpl value,
          $Res Function(_$SessionRequestImpl) then) =
      __$$SessionRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'request_token') String requestToken});
}

/// @nodoc
class __$$SessionRequestImplCopyWithImpl<$Res>
    extends _$SessionRequestCopyWithImpl<$Res, _$SessionRequestImpl>
    implements _$$SessionRequestImplCopyWith<$Res> {
  __$$SessionRequestImplCopyWithImpl(
      _$SessionRequestImpl _value, $Res Function(_$SessionRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestToken = null,
  }) {
    return _then(_$SessionRequestImpl(
      requestToken: null == requestToken
          ? _value.requestToken
          : requestToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionRequestImpl implements _SessionRequest {
  const _$SessionRequestImpl(
      {@JsonKey(name: 'request_token') required this.requestToken});

  factory _$SessionRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionRequestImplFromJson(json);

  @override
  @JsonKey(name: 'request_token')
  final String requestToken;

  @override
  String toString() {
    return 'SessionRequest(requestToken: $requestToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionRequestImpl &&
            (identical(other.requestToken, requestToken) ||
                other.requestToken == requestToken));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, requestToken);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionRequestImplCopyWith<_$SessionRequestImpl> get copyWith =>
      __$$SessionRequestImplCopyWithImpl<_$SessionRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionRequestImplToJson(
      this,
    );
  }
}

abstract class _SessionRequest implements SessionRequest {
  const factory _SessionRequest(
      {@JsonKey(name: 'request_token')
      required final String requestToken}) = _$SessionRequestImpl;

  factory _SessionRequest.fromJson(Map<String, dynamic> json) =
      _$SessionRequestImpl.fromJson;

  @override
  @JsonKey(name: 'request_token')
  String get requestToken;
  @override
  @JsonKey(ignore: true)
  _$$SessionRequestImplCopyWith<_$SessionRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeleteSessionRequest _$DeleteSessionRequestFromJson(Map<String, dynamic> json) {
  return _DeleteSessionRequest.fromJson(json);
}

/// @nodoc
mixin _$DeleteSessionRequest {
  @JsonKey(name: 'session_id')
  String get sessionId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeleteSessionRequestCopyWith<DeleteSessionRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeleteSessionRequestCopyWith<$Res> {
  factory $DeleteSessionRequestCopyWith(DeleteSessionRequest value,
          $Res Function(DeleteSessionRequest) then) =
      _$DeleteSessionRequestCopyWithImpl<$Res, DeleteSessionRequest>;
  @useResult
  $Res call({@JsonKey(name: 'session_id') String sessionId});
}

/// @nodoc
class _$DeleteSessionRequestCopyWithImpl<$Res,
        $Val extends DeleteSessionRequest>
    implements $DeleteSessionRequestCopyWith<$Res> {
  _$DeleteSessionRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
  }) {
    return _then(_value.copyWith(
      sessionId: null == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeleteSessionRequestImplCopyWith<$Res>
    implements $DeleteSessionRequestCopyWith<$Res> {
  factory _$$DeleteSessionRequestImplCopyWith(_$DeleteSessionRequestImpl value,
          $Res Function(_$DeleteSessionRequestImpl) then) =
      __$$DeleteSessionRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'session_id') String sessionId});
}

/// @nodoc
class __$$DeleteSessionRequestImplCopyWithImpl<$Res>
    extends _$DeleteSessionRequestCopyWithImpl<$Res, _$DeleteSessionRequestImpl>
    implements _$$DeleteSessionRequestImplCopyWith<$Res> {
  __$$DeleteSessionRequestImplCopyWithImpl(_$DeleteSessionRequestImpl _value,
      $Res Function(_$DeleteSessionRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
  }) {
    return _then(_$DeleteSessionRequestImpl(
      sessionId: null == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeleteSessionRequestImpl implements _DeleteSessionRequest {
  const _$DeleteSessionRequestImpl(
      {@JsonKey(name: 'session_id') required this.sessionId});

  factory _$DeleteSessionRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeleteSessionRequestImplFromJson(json);

  @override
  @JsonKey(name: 'session_id')
  final String sessionId;

  @override
  String toString() {
    return 'DeleteSessionRequest(sessionId: $sessionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteSessionRequestImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, sessionId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteSessionRequestImplCopyWith<_$DeleteSessionRequestImpl>
      get copyWith =>
          __$$DeleteSessionRequestImplCopyWithImpl<_$DeleteSessionRequestImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeleteSessionRequestImplToJson(
      this,
    );
  }
}

abstract class _DeleteSessionRequest implements DeleteSessionRequest {
  const factory _DeleteSessionRequest(
          {@JsonKey(name: 'session_id') required final String sessionId}) =
      _$DeleteSessionRequestImpl;

  factory _DeleteSessionRequest.fromJson(Map<String, dynamic> json) =
      _$DeleteSessionRequestImpl.fromJson;

  @override
  @JsonKey(name: 'session_id')
  String get sessionId;
  @override
  @JsonKey(ignore: true)
  _$$DeleteSessionRequestImplCopyWith<_$DeleteSessionRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GravatarAvatar _$GravatarAvatarFromJson(Map<String, dynamic> json) {
  return _GravatarAvatar.fromJson(json);
}

/// @nodoc
mixin _$GravatarAvatar {
  String get hash => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GravatarAvatarCopyWith<GravatarAvatar> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GravatarAvatarCopyWith<$Res> {
  factory $GravatarAvatarCopyWith(
          GravatarAvatar value, $Res Function(GravatarAvatar) then) =
      _$GravatarAvatarCopyWithImpl<$Res, GravatarAvatar>;
  @useResult
  $Res call({String hash});
}

/// @nodoc
class _$GravatarAvatarCopyWithImpl<$Res, $Val extends GravatarAvatar>
    implements $GravatarAvatarCopyWith<$Res> {
  _$GravatarAvatarCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hash = null,
  }) {
    return _then(_value.copyWith(
      hash: null == hash
          ? _value.hash
          : hash // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GravatarAvatarImplCopyWith<$Res>
    implements $GravatarAvatarCopyWith<$Res> {
  factory _$$GravatarAvatarImplCopyWith(_$GravatarAvatarImpl value,
          $Res Function(_$GravatarAvatarImpl) then) =
      __$$GravatarAvatarImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String hash});
}

/// @nodoc
class __$$GravatarAvatarImplCopyWithImpl<$Res>
    extends _$GravatarAvatarCopyWithImpl<$Res, _$GravatarAvatarImpl>
    implements _$$GravatarAvatarImplCopyWith<$Res> {
  __$$GravatarAvatarImplCopyWithImpl(
      _$GravatarAvatarImpl _value, $Res Function(_$GravatarAvatarImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hash = null,
  }) {
    return _then(_$GravatarAvatarImpl(
      hash: null == hash
          ? _value.hash
          : hash // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GravatarAvatarImpl implements _GravatarAvatar {
  const _$GravatarAvatarImpl({required this.hash});

  factory _$GravatarAvatarImpl.fromJson(Map<String, dynamic> json) =>
      _$$GravatarAvatarImplFromJson(json);

  @override
  final String hash;

  @override
  String toString() {
    return 'GravatarAvatar(hash: $hash)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GravatarAvatarImpl &&
            (identical(other.hash, hash) || other.hash == hash));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, hash);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GravatarAvatarImplCopyWith<_$GravatarAvatarImpl> get copyWith =>
      __$$GravatarAvatarImplCopyWithImpl<_$GravatarAvatarImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GravatarAvatarImplToJson(
      this,
    );
  }
}

abstract class _GravatarAvatar implements GravatarAvatar {
  const factory _GravatarAvatar({required final String hash}) =
      _$GravatarAvatarImpl;

  factory _GravatarAvatar.fromJson(Map<String, dynamic> json) =
      _$GravatarAvatarImpl.fromJson;

  @override
  String get hash;
  @override
  @JsonKey(ignore: true)
  _$$GravatarAvatarImplCopyWith<_$GravatarAvatarImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TmdbAvatar _$TmdbAvatarFromJson(Map<String, dynamic> json) {
  return _TmdbAvatar.fromJson(json);
}

/// @nodoc
mixin _$TmdbAvatar {
  @JsonKey(name: 'avatar_path')
  String? get avatarPath => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TmdbAvatarCopyWith<TmdbAvatar> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TmdbAvatarCopyWith<$Res> {
  factory $TmdbAvatarCopyWith(
          TmdbAvatar value, $Res Function(TmdbAvatar) then) =
      _$TmdbAvatarCopyWithImpl<$Res, TmdbAvatar>;
  @useResult
  $Res call({@JsonKey(name: 'avatar_path') String? avatarPath});
}

/// @nodoc
class _$TmdbAvatarCopyWithImpl<$Res, $Val extends TmdbAvatar>
    implements $TmdbAvatarCopyWith<$Res> {
  _$TmdbAvatarCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? avatarPath = freezed,
  }) {
    return _then(_value.copyWith(
      avatarPath: freezed == avatarPath
          ? _value.avatarPath
          : avatarPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TmdbAvatarImplCopyWith<$Res>
    implements $TmdbAvatarCopyWith<$Res> {
  factory _$$TmdbAvatarImplCopyWith(
          _$TmdbAvatarImpl value, $Res Function(_$TmdbAvatarImpl) then) =
      __$$TmdbAvatarImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'avatar_path') String? avatarPath});
}

/// @nodoc
class __$$TmdbAvatarImplCopyWithImpl<$Res>
    extends _$TmdbAvatarCopyWithImpl<$Res, _$TmdbAvatarImpl>
    implements _$$TmdbAvatarImplCopyWith<$Res> {
  __$$TmdbAvatarImplCopyWithImpl(
      _$TmdbAvatarImpl _value, $Res Function(_$TmdbAvatarImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? avatarPath = freezed,
  }) {
    return _then(_$TmdbAvatarImpl(
      avatarPath: freezed == avatarPath
          ? _value.avatarPath
          : avatarPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TmdbAvatarImpl implements _TmdbAvatar {
  const _$TmdbAvatarImpl({@JsonKey(name: 'avatar_path') this.avatarPath});

  factory _$TmdbAvatarImpl.fromJson(Map<String, dynamic> json) =>
      _$$TmdbAvatarImplFromJson(json);

  @override
  @JsonKey(name: 'avatar_path')
  final String? avatarPath;

  @override
  String toString() {
    return 'TmdbAvatar(avatarPath: $avatarPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TmdbAvatarImpl &&
            (identical(other.avatarPath, avatarPath) ||
                other.avatarPath == avatarPath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, avatarPath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TmdbAvatarImplCopyWith<_$TmdbAvatarImpl> get copyWith =>
      __$$TmdbAvatarImplCopyWithImpl<_$TmdbAvatarImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TmdbAvatarImplToJson(
      this,
    );
  }
}

abstract class _TmdbAvatar implements TmdbAvatar {
  const factory _TmdbAvatar(
          {@JsonKey(name: 'avatar_path') final String? avatarPath}) =
      _$TmdbAvatarImpl;

  factory _TmdbAvatar.fromJson(Map<String, dynamic> json) =
      _$TmdbAvatarImpl.fromJson;

  @override
  @JsonKey(name: 'avatar_path')
  String? get avatarPath;
  @override
  @JsonKey(ignore: true)
  _$$TmdbAvatarImplCopyWith<_$TmdbAvatarImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AccountAvatar _$AccountAvatarFromJson(Map<String, dynamic> json) {
  return _AccountAvatar.fromJson(json);
}

/// @nodoc
mixin _$AccountAvatar {
  GravatarAvatar get gravatar => throw _privateConstructorUsedError;
  TmdbAvatar get tmdb => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AccountAvatarCopyWith<AccountAvatar> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccountAvatarCopyWith<$Res> {
  factory $AccountAvatarCopyWith(
          AccountAvatar value, $Res Function(AccountAvatar) then) =
      _$AccountAvatarCopyWithImpl<$Res, AccountAvatar>;
  @useResult
  $Res call({GravatarAvatar gravatar, TmdbAvatar tmdb});

  $GravatarAvatarCopyWith<$Res> get gravatar;
  $TmdbAvatarCopyWith<$Res> get tmdb;
}

/// @nodoc
class _$AccountAvatarCopyWithImpl<$Res, $Val extends AccountAvatar>
    implements $AccountAvatarCopyWith<$Res> {
  _$AccountAvatarCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? gravatar = null,
    Object? tmdb = null,
  }) {
    return _then(_value.copyWith(
      gravatar: null == gravatar
          ? _value.gravatar
          : gravatar // ignore: cast_nullable_to_non_nullable
              as GravatarAvatar,
      tmdb: null == tmdb
          ? _value.tmdb
          : tmdb // ignore: cast_nullable_to_non_nullable
              as TmdbAvatar,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $GravatarAvatarCopyWith<$Res> get gravatar {
    return $GravatarAvatarCopyWith<$Res>(_value.gravatar, (value) {
      return _then(_value.copyWith(gravatar: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $TmdbAvatarCopyWith<$Res> get tmdb {
    return $TmdbAvatarCopyWith<$Res>(_value.tmdb, (value) {
      return _then(_value.copyWith(tmdb: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AccountAvatarImplCopyWith<$Res>
    implements $AccountAvatarCopyWith<$Res> {
  factory _$$AccountAvatarImplCopyWith(
          _$AccountAvatarImpl value, $Res Function(_$AccountAvatarImpl) then) =
      __$$AccountAvatarImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GravatarAvatar gravatar, TmdbAvatar tmdb});

  @override
  $GravatarAvatarCopyWith<$Res> get gravatar;
  @override
  $TmdbAvatarCopyWith<$Res> get tmdb;
}

/// @nodoc
class __$$AccountAvatarImplCopyWithImpl<$Res>
    extends _$AccountAvatarCopyWithImpl<$Res, _$AccountAvatarImpl>
    implements _$$AccountAvatarImplCopyWith<$Res> {
  __$$AccountAvatarImplCopyWithImpl(
      _$AccountAvatarImpl _value, $Res Function(_$AccountAvatarImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? gravatar = null,
    Object? tmdb = null,
  }) {
    return _then(_$AccountAvatarImpl(
      gravatar: null == gravatar
          ? _value.gravatar
          : gravatar // ignore: cast_nullable_to_non_nullable
              as GravatarAvatar,
      tmdb: null == tmdb
          ? _value.tmdb
          : tmdb // ignore: cast_nullable_to_non_nullable
              as TmdbAvatar,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AccountAvatarImpl implements _AccountAvatar {
  const _$AccountAvatarImpl({required this.gravatar, required this.tmdb});

  factory _$AccountAvatarImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccountAvatarImplFromJson(json);

  @override
  final GravatarAvatar gravatar;
  @override
  final TmdbAvatar tmdb;

  @override
  String toString() {
    return 'AccountAvatar(gravatar: $gravatar, tmdb: $tmdb)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccountAvatarImpl &&
            (identical(other.gravatar, gravatar) ||
                other.gravatar == gravatar) &&
            (identical(other.tmdb, tmdb) || other.tmdb == tmdb));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, gravatar, tmdb);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AccountAvatarImplCopyWith<_$AccountAvatarImpl> get copyWith =>
      __$$AccountAvatarImplCopyWithImpl<_$AccountAvatarImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AccountAvatarImplToJson(
      this,
    );
  }
}

abstract class _AccountAvatar implements AccountAvatar {
  const factory _AccountAvatar(
      {required final GravatarAvatar gravatar,
      required final TmdbAvatar tmdb}) = _$AccountAvatarImpl;

  factory _AccountAvatar.fromJson(Map<String, dynamic> json) =
      _$AccountAvatarImpl.fromJson;

  @override
  GravatarAvatar get gravatar;
  @override
  TmdbAvatar get tmdb;
  @override
  @JsonKey(ignore: true)
  _$$AccountAvatarImplCopyWith<_$AccountAvatarImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AccountResponse _$AccountResponseFromJson(Map<String, dynamic> json) {
  return _AccountResponse.fromJson(json);
}

/// @nodoc
mixin _$AccountResponse {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  AccountAvatar get avatar => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AccountResponseCopyWith<AccountResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccountResponseCopyWith<$Res> {
  factory $AccountResponseCopyWith(
          AccountResponse value, $Res Function(AccountResponse) then) =
      _$AccountResponseCopyWithImpl<$Res, AccountResponse>;
  @useResult
  $Res call({int id, String name, String username, AccountAvatar avatar});

  $AccountAvatarCopyWith<$Res> get avatar;
}

/// @nodoc
class _$AccountResponseCopyWithImpl<$Res, $Val extends AccountResponse>
    implements $AccountResponseCopyWith<$Res> {
  _$AccountResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? username = null,
    Object? avatar = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      avatar: null == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as AccountAvatar,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AccountAvatarCopyWith<$Res> get avatar {
    return $AccountAvatarCopyWith<$Res>(_value.avatar, (value) {
      return _then(_value.copyWith(avatar: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AccountResponseImplCopyWith<$Res>
    implements $AccountResponseCopyWith<$Res> {
  factory _$$AccountResponseImplCopyWith(_$AccountResponseImpl value,
          $Res Function(_$AccountResponseImpl) then) =
      __$$AccountResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String username, AccountAvatar avatar});

  @override
  $AccountAvatarCopyWith<$Res> get avatar;
}

/// @nodoc
class __$$AccountResponseImplCopyWithImpl<$Res>
    extends _$AccountResponseCopyWithImpl<$Res, _$AccountResponseImpl>
    implements _$$AccountResponseImplCopyWith<$Res> {
  __$$AccountResponseImplCopyWithImpl(
      _$AccountResponseImpl _value, $Res Function(_$AccountResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? username = null,
    Object? avatar = null,
  }) {
    return _then(_$AccountResponseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      avatar: null == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as AccountAvatar,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AccountResponseImpl implements _AccountResponse {
  const _$AccountResponseImpl(
      {required this.id,
      this.name = '',
      required this.username,
      required this.avatar});

  factory _$AccountResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccountResponseImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey()
  final String name;
  @override
  final String username;
  @override
  final AccountAvatar avatar;

  @override
  String toString() {
    return 'AccountResponse(id: $id, name: $name, username: $username, avatar: $avatar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccountResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.avatar, avatar) || other.avatar == avatar));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, username, avatar);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AccountResponseImplCopyWith<_$AccountResponseImpl> get copyWith =>
      __$$AccountResponseImplCopyWithImpl<_$AccountResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AccountResponseImplToJson(
      this,
    );
  }
}

abstract class _AccountResponse implements AccountResponse {
  const factory _AccountResponse(
      {required final int id,
      final String name,
      required final String username,
      required final AccountAvatar avatar}) = _$AccountResponseImpl;

  factory _AccountResponse.fromJson(Map<String, dynamic> json) =
      _$AccountResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get username;
  @override
  AccountAvatar get avatar;
  @override
  @JsonKey(ignore: true)
  _$$AccountResponseImplCopyWith<_$AccountResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GuestSessionResponse _$GuestSessionResponseFromJson(Map<String, dynamic> json) {
  return _GuestSessionResponse.fromJson(json);
}

/// @nodoc
mixin _$GuestSessionResponse {
  bool get success => throw _privateConstructorUsedError;
  @JsonKey(name: 'guest_session_id')
  String get guestSessionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  String get expiresAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GuestSessionResponseCopyWith<GuestSessionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GuestSessionResponseCopyWith<$Res> {
  factory $GuestSessionResponseCopyWith(GuestSessionResponse value,
          $Res Function(GuestSessionResponse) then) =
      _$GuestSessionResponseCopyWithImpl<$Res, GuestSessionResponse>;
  @useResult
  $Res call(
      {bool success,
      @JsonKey(name: 'guest_session_id') String guestSessionId,
      @JsonKey(name: 'expires_at') String expiresAt});
}

/// @nodoc
class _$GuestSessionResponseCopyWithImpl<$Res,
        $Val extends GuestSessionResponse>
    implements $GuestSessionResponseCopyWith<$Res> {
  _$GuestSessionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? guestSessionId = null,
    Object? expiresAt = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      guestSessionId: null == guestSessionId
          ? _value.guestSessionId
          : guestSessionId // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GuestSessionResponseImplCopyWith<$Res>
    implements $GuestSessionResponseCopyWith<$Res> {
  factory _$$GuestSessionResponseImplCopyWith(_$GuestSessionResponseImpl value,
          $Res Function(_$GuestSessionResponseImpl) then) =
      __$$GuestSessionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      @JsonKey(name: 'guest_session_id') String guestSessionId,
      @JsonKey(name: 'expires_at') String expiresAt});
}

/// @nodoc
class __$$GuestSessionResponseImplCopyWithImpl<$Res>
    extends _$GuestSessionResponseCopyWithImpl<$Res, _$GuestSessionResponseImpl>
    implements _$$GuestSessionResponseImplCopyWith<$Res> {
  __$$GuestSessionResponseImplCopyWithImpl(_$GuestSessionResponseImpl _value,
      $Res Function(_$GuestSessionResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? guestSessionId = null,
    Object? expiresAt = null,
  }) {
    return _then(_$GuestSessionResponseImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      guestSessionId: null == guestSessionId
          ? _value.guestSessionId
          : guestSessionId // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GuestSessionResponseImpl implements _GuestSessionResponse {
  const _$GuestSessionResponseImpl(
      {required this.success,
      @JsonKey(name: 'guest_session_id') required this.guestSessionId,
      @JsonKey(name: 'expires_at') required this.expiresAt});

  factory _$GuestSessionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GuestSessionResponseImplFromJson(json);

  @override
  final bool success;
  @override
  @JsonKey(name: 'guest_session_id')
  final String guestSessionId;
  @override
  @JsonKey(name: 'expires_at')
  final String expiresAt;

  @override
  String toString() {
    return 'GuestSessionResponse(success: $success, guestSessionId: $guestSessionId, expiresAt: $expiresAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GuestSessionResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.guestSessionId, guestSessionId) ||
                other.guestSessionId == guestSessionId) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, success, guestSessionId, expiresAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GuestSessionResponseImplCopyWith<_$GuestSessionResponseImpl>
      get copyWith =>
          __$$GuestSessionResponseImplCopyWithImpl<_$GuestSessionResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GuestSessionResponseImplToJson(
      this,
    );
  }
}

abstract class _GuestSessionResponse implements GuestSessionResponse {
  const factory _GuestSessionResponse(
      {required final bool success,
      @JsonKey(name: 'guest_session_id') required final String guestSessionId,
      @JsonKey(name: 'expires_at')
      required final String expiresAt}) = _$GuestSessionResponseImpl;

  factory _GuestSessionResponse.fromJson(Map<String, dynamic> json) =
      _$GuestSessionResponseImpl.fromJson;

  @override
  bool get success;
  @override
  @JsonKey(name: 'guest_session_id')
  String get guestSessionId;
  @override
  @JsonKey(name: 'expires_at')
  String get expiresAt;
  @override
  @JsonKey(ignore: true)
  _$$GuestSessionResponseImplCopyWith<_$GuestSessionResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
