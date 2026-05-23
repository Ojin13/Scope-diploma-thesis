namespace Scope.Domain;

public static class ErrorCodes
{
    // Generic
    public const string Error = "ERROR";
    public const string InternalServerError = "INTERNAL_SERVER_ERROR";
    public const string Forbidden = "FORBIDDEN";
    public const string Unauthorized = "UNAUTHORIZED";
    public const string InvalidRequest = "INVALID_REQUEST";
    public const string InvalidContentType = "INVALID_CONTENT_TYPE";

    // Authentication
    public const string AuthenticationError = "AUTHENTICATION_ERROR";
    public const string AuthenticationRequired = "AUTHENTICATION_REQUIRED";
    public const string InvalidToken = "INVALID_TOKEN";
    public const string InvalidTokenFormat = "INVALID_TOKEN_FORMAT";

    // App Check
    public const string AppCheckFailed = "APP_CHECK_FAILED";
    public const string AppCheckTokenMissing = "APP_CHECK_TOKEN_MISSING";
    public const string AppCheckTokenEmpty = "APP_CHECK_TOKEN_EMPTY";
    public const string AppCheckTokenInvalid = "APP_CHECK_TOKEN_INVALID";

    // HMAC
    public const string HmacFailed = "HMAC_FAILED";
    public const string HmacMissing = "HMAC_MISSING";
    public const string HmacTimestampInvalid = "HMAC_TIMESTAMP_INVALID";
    public const string HmacTimestampExpired = "HMAC_TIMESTAMP_EXPIRED";
    public const string HmacBodyTooLarge = "HMAC_BODY_TOO_LARGE";
    public const string HmacUserNotFound = "HMAC_USER_NOT_FOUND";
    public const string HmacKeyNotFound = "HMAC_KEY_NOT_FOUND";
    public const string HmacInvalid = "HMAC_INVALID";

    // User
    public const string UserNotFound = "USER_NOT_FOUND";
    public const string UserAlreadyExists = "USER_ALREADY_EXISTS";
    public const string DeleteFailed = "DELETE_FAILED";
    public const string ResetFailed = "RESET_FAILED";
    public const string ResetRequired = "RESET_REQUIRED";
    public const string AccountDeleted = "ACCOUNT_DELETED";
    public const string EncryptionKeyNotFound = "ENCRYPTION_KEY_NOT_FOUND";
    public const string AvatarClassAlreadySelected = "AVATAR_CLASS_ALREADY_SELECTED";

    // Habits
    public const string PremadeHabitNotFound = "PREMADE_HABIT_NOT_FOUND";
    public const string IntervalNotFound = "INTERVAL_NOT_FOUND";
    public const string InvalidHabitStats = "INVALID_HABIT_STATS";

    // Key Transfer
    public const string SessionNotFound = "SESSION_NOT_FOUND";
    public const string SessionExpired = "SESSION_EXPIRED";

    // Journal AI analysis
    public const string JournalAnalysisAlreadyDone = "JOURNAL_ANALYSIS_ALREADY_DONE";
    public const string JournalAnalysisNotAllowed = "JOURNAL_ANALYSIS_NOT_ALLOWED";
    public const string JournalAnalysisFailed = "JOURNAL_ANALYSIS_FAILED";
    public const string JournalAnalysisInvalidResult = "JOURNAL_ANALYSIS_INVALID_RESULT";

    // Arena
    public const string NoOpponentFound = "NO_OPPONENT_FOUND";
    public const string InsufficientGold = "INSUFFICIENT_GOLD";
    public const string InvalidArenaEntryCost = "INVALID_ARENA_ENTRY_COST";
}
