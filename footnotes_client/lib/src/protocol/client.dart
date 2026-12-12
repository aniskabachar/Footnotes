/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:footnotes_client/src/protocol/community/answer.dart'
    as _ijeigjku;
import 'package:footnotes_client/src/protocol/community/question_thread.dart'
    as _ibcsxehe;
import 'package:footnotes_client/src/protocol/stories/era.dart' as _id3kcfcf;
import 'package:footnotes_client/src/protocol/stories/story.dart' as _i08uoyfg;
import 'package:footnotes_client/src/protocol/stories/story_detail.dart'
    as _icdl0nmh;
import 'package:footnotes_client/src/protocol/stories/story_draft.dart'
    as _iweikfpv;
import 'package:footnotes_client/src/protocol/stories/story_summary.dart'
    as _itnd6qxh;
import 'package:footnotes_client/src/protocol/stories/upload_ticket.dart'
    as _iabx2lfb;
import 'package:footnotes_client/src/protocol/tours/tour_event.dart'
    as _i6ow7xms;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Question pins (F7): "What was this building?" pinned to a spot, answered
/// by people who know.
/// {@category Endpoint}
class EndpointQuestion extends _isc.EndpointRef {
  EndpointQuestion(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'question';

  /// Questions within [radiusMeters], nearest first, with their answers.
  _ida.Future<List<_ibcsxehe.QuestionThread>> nearby(
    double latitude,
    double longitude,
    double radiusMeters,
  ) => caller.callServerEndpoint<List<_ibcsxehe.QuestionThread>>(
    'question',
    'nearby',
    {
      'latitude': latitude,
      'longitude': longitude,
      'radiusMeters': radiusMeters,
    },
  );

  /// Pins a new question at the caller's position.
  _ida.Future<_ibcsxehe.QuestionThread> ask(
    double latitude,
    double longitude,
    String text,
  ) => caller.callServerEndpoint<_ibcsxehe.QuestionThread>(
    'question',
    'ask',
    {
      'latitude': latitude,
      'longitude': longitude,
      'text': text,
    },
  );

  /// Adds an answer to a question.
  _ida.Future<_ijeigjku.Answer> answer(
    int questionId,
    String text,
  ) => caller.callServerEndpoint<_ijeigjku.Answer>(
    'question',
    'answer',
    {
      'questionId': questionId,
      'text': text,
    },
  );
}

/// Adding an oral-history story (F4): signed-in users upload their
/// recordings and photos, get a transcript from Gnani, and submit the story
/// for moderation. New stories stay `pending` until a moderator approves
/// them.
/// {@category Endpoint}
class EndpointContribute extends _isc.EndpointRef {
  EndpointContribute(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'contribute';

  /// Permission to upload one file of [kind] (storyAudio, permissionAudio,
  /// thenPhoto or nowPhoto). The server picks the path, inside the caller's
  /// own folder.
  _ida.Future<_iabx2lfb.UploadTicket> uploadTicket(
    String kind,
    String extension,
    int sizeBytes,
  ) => caller.callServerEndpoint<_iabx2lfb.UploadTicket>(
    'contribute',
    'uploadTicket',
    {
      'kind': kind,
      'extension': extension,
      'sizeBytes': sizeBytes,
    },
  );

  /// Transcribes an uploaded recording with Gnani speech-to-text. The clip
  /// must be at most 30 seconds long. [language] is a BCP-47 code such as
  /// hi-IN, or `indic-auto` to detect it.
  _ida.Future<String> transcribe(
    String path,
    String language,
  ) => caller.callServerEndpoint<String>(
    'contribute',
    'transcribe',
    {
      'path': path,
      'language': language,
    },
  );

  /// Submits a story for moderation. Source, permission and the recorded
  /// permission clip are required.
  _ida.Future<_i08uoyfg.Story> submit(_iweikfpv.StoryDraft draft) =>
      caller.callServerEndpoint<_i08uoyfg.Story>(
        'contribute',
        'submit',
        {'draft': draft},
      );

  /// The caller's own submissions with their moderation status, newest
  /// first.
  _ida.Future<List<_i08uoyfg.Story>> myStories() =>
      caller.callServerEndpoint<List<_i08uoyfg.Story>>(
        'contribute',
        'myStories',
        {},
      );
}

/// Approving or rejecting submitted stories (F4) and adding translations.
/// Moderators are the emails in the `adminEmails` password, or accounts
/// with the admin scope.
/// {@category Endpoint}
class EndpointModeration extends _isc.EndpointRef {
  EndpointModeration(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'moderation';

  /// Whether the caller is a moderator, so the app can show the review queue.
  _ida.Future<bool> isModerator() => caller.callServerEndpoint<bool>(
    'moderation',
    'isModerator',
    {},
  );

  /// Stories waiting for review, oldest first.
  _ida.Future<List<_i08uoyfg.Story>> pending() =>
      caller.callServerEndpoint<List<_i08uoyfg.Story>>(
        'moderation',
        'pending',
        {},
      );

  /// Puts the story on the map and starts preparing its narrations.
  _ida.Future<void> approve(int storyId) => caller.callServerEndpoint<void>(
    'moderation',
    'approve',
    {'storyId': storyId},
  );

  _ida.Future<void> reject(int storyId) => caller.callServerEndpoint<void>(
    'moderation',
    'reject',
    {'storyId': storyId},
  );

  /// Sets the story's text in [language] (one Gnani speaks, other than the
  /// story's own). Empty [text] removes the translation. Returns the
  /// updated story; its narration in [language] is prepared in the
  /// background.
  _ida.Future<_i08uoyfg.Story> setTranslation(
    int storyId,
    String language,
    String text,
  ) => caller.callServerEndpoint<_i08uoyfg.Story>(
    'moderation',
    'setTranslation',
    {
      'storyId': storyId,
      'language': language,
      'text': text,
    },
  );

  /// Prepares narrations of every approved story in all its languages, in
  /// the background, so listeners never wait. Returns how many stories were
  /// queued.
  _ida.Future<int> prepareAllNarrations() => caller.callServerEndpoint<int>(
    'moderation',
    'prepareAllNarrations',
    {},
  );
}

/// Stories pinned to places: the map's pins (F1), the story page (F2) and
/// "confirmed by locals" (F6).
///
/// A story's content is only returned to callers standing within
/// [unlockRadiusMeters] of it ("walk-up unlock"), or following a group tour
/// that includes it. The demo location override in the app works by sending
/// the chosen location, so no special server mode is needed for it.
/// {@category Endpoint}
class EndpointStory extends _isc.EndpointRef {
  EndpointStory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'story';

  /// Approved stories within [radiusMeters] of the caller, nearest first.
  /// Pass [era] to only get stories from that period.
  _ida.Future<List<_itnd6qxh.StorySummary>> nearby(
    double latitude,
    double longitude,
    double radiusMeters,
    _id3kcfcf.Era? era,
  ) => caller.callServerEndpoint<List<_itnd6qxh.StorySummary>>(
    'story',
    'nearby',
    {
      'latitude': latitude,
      'longitude': longitude,
      'radiusMeters': radiusMeters,
      'era': era,
    },
  );

  /// The full story, if the caller is within [unlockRadiusMeters] of it or
  /// follows the active tour [tourCode] that includes it.
  ///
  /// Throws [FootnotesException] with code `notFound` when the story does
  /// not exist or is not approved, and `locked` when the caller is too far.
  _ida.Future<_icdl0nmh.StoryDetail> getStory(
    int id,
    double latitude,
    double longitude,
    String? tourCode,
  ) => caller.callServerEndpoint<_icdl0nmh.StoryDetail>(
    'story',
    'getStory',
    {
      'id': id,
      'latitude': latitude,
      'longitude': longitude,
      'tourCode': tourCode,
    },
  );

  /// Marks the story as confirmed by the signed-in user ("I know this is
  /// true"). Confirming twice has no effect.
  _ida.Future<_icdl0nmh.StoryDetail> confirm(int id) =>
      caller.callServerEndpoint<_icdl0nmh.StoryDetail>(
        'story',
        'confirm',
        {'id': id},
      );

  /// Takes the signed-in user's confirmation back.
  _ida.Future<_icdl0nmh.StoryDetail> unconfirm(int id) =>
      caller.callServerEndpoint<_icdl0nmh.StoryDetail>(
        'story',
        'unconfirm',
        {'id': id},
      );
}

/// Group tour mode (F8). A signed-in guide creates a tour from a list of
/// stories and shares a 6-letter code. Anyone can join with the code. When
/// the guide moves to the next stop, every phone in the tour follows, live,
/// through a Serverpod stream.
/// {@category Endpoint}
class EndpointTour extends _isc.EndpointRef {
  EndpointTour(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tour';

  /// Starts a tour through [storyIds] (approved stories, in order).
  _ida.Future<_i6ow7xms.TourEvent> create(List<int> storyIds) =>
      caller.callServerEndpoint<_i6ow7xms.TourEvent>(
        'tour',
        'create',
        {'storyIds': storyIds},
      );

  /// The tour's current state, to join it.
  _ida.Future<_i6ow7xms.TourEvent> join(String code) =>
      caller.callServerEndpoint<_i6ow7xms.TourEvent>(
        'tour',
        'join',
        {'code': code},
      );

  /// Moves everyone to the next stop. Guide only.
  _ida.Future<_i6ow7xms.TourEvent> next(String code) =>
      caller.callServerEndpoint<_i6ow7xms.TourEvent>(
        'tour',
        'next',
        {'code': code},
      );

  /// Moves everyone back one stop. Guide only.
  _ida.Future<_i6ow7xms.TourEvent> previous(String code) =>
      caller.callServerEndpoint<_i6ow7xms.TourEvent>(
        'tour',
        'previous',
        {'code': code},
      );

  /// Ends the tour for everyone. Guide only.
  _ida.Future<_i6ow7xms.TourEvent> end(String code) =>
      caller.callServerEndpoint<_i6ow7xms.TourEvent>(
        'tour',
        'end',
        {'code': code},
      );

  /// Live tour state: the current state first, then every change made by
  /// the guide. The stream ends when the tour ends.
  _ida.Stream<_i6ow7xms.TourEvent> watch(String code) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i6ow7xms.TourEvent>,
        _i6ow7xms.TourEvent
      >(
        'tour',
        'watch',
        {'code': code},
        {},
      );
}

/// Story narration in the listener's language (F3), spoken by Gnani and
/// cached in public file storage (see `narrations.dart`).
/// {@category Endpoint}
class EndpointNarration extends _isc.EndpointRef {
  EndpointNarration(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'narration';

  /// URL of an MP3 narration of the story in [language], or null when Gnani
  /// is not configured or failed. The app then speaks the text on the device
  /// instead.
  ///
  /// [language] must be the story's own language or one of its
  /// translations. The same access rules as reading the story apply.
  _ida.Future<String?> getNarration(
    int storyId,
    String language,
    double latitude,
    double longitude,
    String? tourCode,
  ) => caller.callServerEndpoint<String?>(
    'narration',
    'getNarration',
    {
      'storyId': storyId,
      'language': language,
      'latitude': latitude,
      'longitude': longitude,
      'tourCode': tourCode,
    },
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointQuestion question = EndpointQuestion(this);

  late final EndpointContribute contribute = EndpointContribute(this);

  late final EndpointModeration moderation = EndpointModeration(this);

  late final EndpointStory story = EndpointStory(this);

  late final EndpointTour tour = EndpointTour(this);

  late final EndpointNarration narration = EndpointNarration(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'question': question,
    'contribute': contribute,
    'moderation': moderation,
    'story': story,
    'tour': tour,
    'narration': narration,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
