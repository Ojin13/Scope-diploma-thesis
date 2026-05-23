// Typed error codes for API responses. Server codes match the SCREAMING_SNAKE_CASE
// names used by the backend GlobalExceptionHandler. Client codes are only used
// locally for things like network failures or parsing issues.
enum ApiErrorCode {
  // Server codes
  // 400
  sessionExpired,
  invalidRequest,
  invalidContentType,

  // 401
  invalidToken,
  invalidTokenFormat,
  authenticationError,
  authenticationRequired,

  // 403
  forbidden,
  unauthorized,
  appCheckTokenMissing,
  appCheckTokenEmpty,
  appCheckTokenInvalid,
  appCheckFailed,
  hmacFailed,
  hmacMissing,
  hmacTimestampInvalid,
  hmacTimestampExpired,
  hmacBodyTooLarge,
  hmacUserNotFound,
  hmacKeyNotFound,
  hmacInvalid,

  // 404
  userNotFound,
  sessionNotFound,
  encryptionKeyNotFound,
  noOpponentFound,
  insufficientGold,
  invalidArenaEntryCost,
  premadeHabitNotFound,
  intervalNotFound,

  // 409
  avatarClassAlreadySelected,
  userAlreadyExists,

  // Account was reset on some device. The client must wipe local state
  // and resync from epoch before retrying.
  resetRequired,

  // Backend user record is gone. The client must sign out fully, wipe local
  // state, clear encryption keys and return to login.
  accountDeleted,

  // 500
  genericError,
  invalidHabitStats,
  journalAnalysisAlreadyDone,
  journalAnalysisNotAllowed,
  journalAnalysisFailed,
  journalAnalysisInvalidResult,
  deleteFailed,
  internalServerError,
  resetFailed,

  // Client-only codes, never sent by backend
  noResponse,
  responseParsingFailed,
  unknownError,
  accountRequired,
  fileTooLarge,
  unknownServerError,

  // Firebase Auth codes, client-only
  emailAlreadyInUse,
  weakPassword,
  invalidEmail,

  // Modern Firebase returns this instead of user-not-found or wrong-password
  // to avoid email enumeration.
  invalidCredentials,

  userDisabled,
  tooManyRequests;

  // Returns the SCREAMING_SNAKE_CASE server string, or null if this code is
  // client-only and has no server representation.
  String? get serverCode => _enumToServerCode[this];

  static ApiErrorCode fromServerCode(String code) {
    return _serverCodeMap[code] ?? unknownServerError;
  }

  static final Map<ApiErrorCode, String> _enumToServerCode = {
    for (final entry in _serverCodeMap.entries) entry.value: entry.key,
  };

  static const _serverCodeMap = <String, ApiErrorCode>{
    'ERROR': genericError,
    'SESSION_EXPIRED': sessionExpired,
    'INVALID_REQUEST': invalidRequest,
    'INVALID_CONTENT_TYPE': invalidContentType,
    'INVALID_TOKEN': invalidToken,
    'INVALID_TOKEN_FORMAT': invalidTokenFormat,
    'AUTHENTICATION_ERROR': authenticationError,
    'AUTHENTICATION_REQUIRED': authenticationRequired,
    'FORBIDDEN': forbidden,
    'UNAUTHORIZED': unauthorized,
    'APP_CHECK_TOKEN_MISSING': appCheckTokenMissing,
    'APP_CHECK_TOKEN_EMPTY': appCheckTokenEmpty,
    'APP_CHECK_TOKEN_INVALID': appCheckTokenInvalid,
    'APP_CHECK_FAILED': appCheckFailed,
    'HMAC_FAILED': hmacFailed,
    'HMAC_MISSING': hmacMissing,
    'HMAC_TIMESTAMP_INVALID': hmacTimestampInvalid,
    'HMAC_TIMESTAMP_EXPIRED': hmacTimestampExpired,
    'HMAC_BODY_TOO_LARGE': hmacBodyTooLarge,
    'HMAC_USER_NOT_FOUND': hmacUserNotFound,
    'HMAC_KEY_NOT_FOUND': hmacKeyNotFound,
    'HMAC_INVALID': hmacInvalid,
    'USER_NOT_FOUND': userNotFound,
    'SESSION_NOT_FOUND': sessionNotFound,
    'ENCRYPTION_KEY_NOT_FOUND': encryptionKeyNotFound,
    'NO_OPPONENT_FOUND': noOpponentFound,
    'INSUFFICIENT_GOLD': insufficientGold,
    'INVALID_ARENA_ENTRY_COST': invalidArenaEntryCost,
    'PREMADE_HABIT_NOT_FOUND': premadeHabitNotFound,
    'INTERVAL_NOT_FOUND': intervalNotFound,
    'USER_ALREADY_EXISTS': userAlreadyExists,
    'DELETE_FAILED': deleteFailed,
    'INTERNAL_SERVER_ERROR': internalServerError,
    'RESET_FAILED': resetFailed,
    'INVALID_HABIT_STATS': invalidHabitStats,
    'JOURNAL_ANALYSIS_ALREADY_DONE': journalAnalysisAlreadyDone,
    'JOURNAL_ANALYSIS_NOT_ALLOWED': journalAnalysisNotAllowed,
    'JOURNAL_ANALYSIS_FAILED': journalAnalysisFailed,
    'JOURNAL_ANALYSIS_INVALID_RESULT': journalAnalysisInvalidResult,
    'ACCOUNT_REQUIRED': accountRequired,
    'AVATAR_CLASS_ALREADY_SELECTED': avatarClassAlreadySelected,
    'RESET_REQUIRED': resetRequired,
    'ACCOUNT_DELETED': accountDeleted,
  };
}
