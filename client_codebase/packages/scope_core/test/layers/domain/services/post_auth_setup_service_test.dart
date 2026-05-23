import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/models/onboarding/onboarding_enums.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/services/post_auth_setup_service.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/link_account_result.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/oauth_sign_in_outcome.dart';
import 'package:scope_core/services/analytics/analytics_constants.dart';
import 'package:scope_core/utils/api_error_code.dart';
import 'package:scope_core/utils/result.dart';

import '../../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockUserRepository mockUserRepository;
  late MockEncryptionService mockEncryptionService;
  late MockSecureStorageRepository mockSecureStorageRepository;
  late MockAnalyticsService mockAnalyticsService;
  late MockSettingsRepository mockSettingsRepository;
  late PostAuthSetupService service;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockUserRepository = MockUserRepository();
    mockEncryptionService = MockEncryptionService();
    mockSecureStorageRepository = MockSecureStorageRepository();
    mockAnalyticsService = MockAnalyticsService();
    mockSettingsRepository = MockSettingsRepository();

    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});

    when(
      () => mockAnalyticsService.setUserId(any()),
    ).thenAnswer((_) async {});

    when(
      () => mockAnalyticsService.setUserProperty(
        name: any(named: 'name'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((_) async {});

    when(
      () => mockSettingsRepository.getOnboardingProfile(),
    ).thenAnswer((_) async => const Failure('No profile'));

    when(
      () => mockSettingsRepository.clearOnboardingProfile(),
    ).thenAnswer((_) async => const Success(true));

    service = PostAuthSetupService(
      mockAuthRepository,
      mockUserRepository,
      mockEncryptionService,
      mockSecureStorageRepository,
      mockAnalyticsService,
      mockSettingsRepository,
    );
  });

  group('setupNewUser', () {
    test(
      'generates encryption key, HMAC key, and recovery code, '
      'creates user on backend, and stores both keys locally',
      () async {
        // Arrange
        when(
          () => mockEncryptionService.createAesKey(),
        ).thenAnswer((_) async => 'test-key');

        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn('ABCD-EFGH-IJKL-MNOP');

        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        ).thenAnswer((_) async => 'encrypted-key');

        when(
          () => mockUserRepository.createUserWithRecoveryCode(
            any(),
            any(),
            any(),
          ),
        ).thenAnswer(
          (_) async => Success(
            AppUser(
              id: 'user-1',
              userName: 'Test User',
              isAnonymous: false,
              email: 'test@test.com',
              isDeleted: false,
              goldAmount: 0,
              expAmount: 0,
            ),
          ),
        );

        when(
          () => mockSecureStorageRepository.setEncryptionKey(any()),
        ).thenAnswer((_) async => const Success(true));

        when(
          () => mockSecureStorageRepository.setHmacKey(any()),
        ).thenAnswer((_) async => const Success(true));

        // Act
        final result = await service.setupNewUser(
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Test User',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Success<String?>>());
        expect((result as Success<String?>).value, 'ABCD-EFGH-IJKL-MNOP');

        verify(() => mockEncryptionService.createAesKey()).called(2);
        verify(() => mockEncryptionService.generateRecoveryCode()).called(1);
        verify(
          () => mockUserRepository.createUserWithRecoveryCode(
            any(),
            'encrypted-key',
            'test-key',
          ),
        ).called(1);
        verify(
          () => mockSecureStorageRepository.setEncryptionKey('test-key'),
        ).called(1);
        verify(
          () => mockSecureStorageRepository.setHmacKey('test-key'),
        ).called(1);
      },
    );

    test(
      'deletes Firebase account and does not store keys '
      'when backend user creation fails with a non-conflict error',
      () async {
        // Arrange
        when(
          () => mockEncryptionService.createAesKey(),
        ).thenAnswer((_) async => 'test-key');

        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn('ABCD-EFGH-IJKL-MNOP');

        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        ).thenAnswer((_) async => 'encrypted-key');

        when(
          () => mockUserRepository.createUserWithRecoveryCode(
            any(),
            any(),
            any(),
          ),
        ).thenAnswer(
          (_) async => const Failure(
            'Backend error',
            errorCode: ApiErrorCode.unknownError,
          ),
        );

        when(
          () => mockAuthRepository.deleteAccount(),
        ).thenAnswer((_) async => const Success(null));

        // Act
        final result = await service.setupNewUser(
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Test User',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Failure<String?>>());
        verify(() => mockAuthRepository.deleteAccount()).called(1);
        verifyNever(
          () => mockSecureStorageRepository.setEncryptionKey(any()),
        );
        verifyNever(() => mockSecureStorageRepository.setHmacKey(any()));
      },
    );

    test(
      'pivots to setupExistingUser when backend returns userAlreadyExists, '
      'does NOT delete Firebase account',
      () async {
        // Arrange
        final existingUser = AppUser(
          id: 'user-1',
          userName: 'Existing User',
          isAnonymous: false,
          email: 'test@test.com',
          isDeleted: false,
          goldAmount: 100,
          expAmount: 50,
        );

        when(
          () => mockEncryptionService.createAesKey(),
        ).thenAnswer((_) async => 'test-key');
        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn('ABCD-EFGH-IJKL-MNOP');
        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        ).thenAnswer((_) async => 'encrypted-key');

        when(
          () => mockUserRepository.createUserWithRecoveryCode(
            any(),
            any(),
            any(),
          ),
        ).thenAnswer(
          (_) async => const Failure(
            'User already exists',
            errorCode: ApiErrorCode.userAlreadyExists,
          ),
        );

        when(
          () => mockUserRepository.fetchHmacKey(),
        ).thenAnswer((_) async => const Success('fetched-hmac-key'));
        when(
          () => mockSecureStorageRepository.setHmacKey(any()),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockUserRepository.fetchCurrentUser(),
        ).thenAnswer((_) async => Success(existingUser));
        when(
          () => mockUserRepository.create(any()),
        ).thenAnswer((_) async => Success(existingUser));

        // Act
        final result = await service.setupNewUser(
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Test User',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Success<String?>>());
        expect((result as Success<String?>).value, isNull);

        verifyNever(() => mockAuthRepository.deleteAccount());

        verify(() => mockUserRepository.fetchHmacKey()).called(1);
        verify(() => mockUserRepository.fetchCurrentUser()).called(1);

        verifyNever(
          () => mockSecureStorageRepository.setEncryptionKey(any()),
        );
      },
    );

    test(
      'surfaces Failure when setupExistingUser pivot fails and still '
      'does NOT delete Firebase account',
      () async {
        // Arrange
        when(
          () => mockEncryptionService.createAesKey(),
        ).thenAnswer((_) async => 'test-key');
        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn('ABCD-EFGH-IJKL-MNOP');
        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        ).thenAnswer((_) async => 'encrypted-key');

        when(
          () => mockUserRepository.createUserWithRecoveryCode(
            any(),
            any(),
            any(),
          ),
        ).thenAnswer(
          (_) async => const Failure(
            'User already exists',
            errorCode: ApiErrorCode.userAlreadyExists,
          ),
        );

        when(
          () => mockUserRepository.fetchHmacKey(),
        ).thenAnswer((_) async => const Failure('Network error'));

        // Act
        final result = await service.setupNewUser(
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Test User',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Failure<String?>>());
        verifyNever(() => mockAuthRepository.deleteAccount());
        verifyNever(
          () => mockSecureStorageRepository.setEncryptionKey(any()),
        );
      },
    );
  });

  group('setupExistingUser', () {
    test(
      'fetches HMAC key first, then fetches user and saves locally',
      () async {
        // Arrange
        final existingUser = AppUser(
          id: 'user-1',
          userName: 'Existing User',
          isAnonymous: false,
          email: 'existing@test.com',
          isDeleted: false,
          goldAmount: 100,
          expAmount: 0,
        );

        when(
          () => mockUserRepository.fetchHmacKey(),
        ).thenAnswer((_) async => const Success('fetched-hmac-key'));

        when(
          () => mockSecureStorageRepository.setHmacKey(any()),
        ).thenAnswer((_) async => const Success(true));

        when(
          () => mockUserRepository.fetchCurrentUser(),
        ).thenAnswer((_) async => Success(existingUser));

        when(
          () => mockUserRepository.create(any()),
        ).thenAnswer((_) async => Success(existingUser));

        // Act
        final result = await service.setupExistingUser(
          userId: 'user-1',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockUserRepository.fetchHmacKey()).called(1);
        verify(
          () => mockSecureStorageRepository.setHmacKey('fetched-hmac-key'),
        ).called(1);
        verify(() => mockUserRepository.fetchCurrentUser()).called(1);
        verify(() => mockUserRepository.create(any())).called(1);
      },
    );

    test(
      'returns Failure when HMAC key fetch fails and does not fetch user',
      () async {
        // Arrange
        when(
          () => mockUserRepository.fetchHmacKey(),
        ).thenAnswer((_) async => const Failure('Network error'));

        // Act
        final result = await service.setupExistingUser(
          userId: 'user-1',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          'Failed to fetch signing key',
        );
        verifyNever(() => mockSecureStorageRepository.setHmacKey(any()));
        verifyNever(() => mockUserRepository.fetchCurrentUser());
      },
    );

    test('returns Failure when current-user fetch fails', () async {
      // Arrange
      when(
        () => mockUserRepository.fetchHmacKey(),
      ).thenAnswer((_) async => const Success('fetched-hmac-key'));

      when(
        () => mockSecureStorageRepository.setHmacKey(any()),
      ).thenAnswer((_) async => const Success(true));

      when(
        () => mockUserRepository.fetchCurrentUser(),
      ).thenAnswer((_) async => const Failure('User not found on server'));

      // Act
      final result = await service.setupExistingUser(
        userId: 'user-1',
        authMethod: EventAuthMethod.email,
      );

      // Assert
      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'Failed to fetch user data');
    });

    test(
      'returns Failure when local user save fails',
      () async {
        // Arrange
        final existingUser = AppUser(
          id: 'user-1',
          userName: 'Existing User',
          isAnonymous: false,
          email: 'existing@test.com',
          isDeleted: false,
          goldAmount: 100,
          expAmount: 0,
        );

        when(
          () => mockUserRepository.fetchHmacKey(),
        ).thenAnswer((_) async => const Success('fetched-hmac-key'));

        when(
          () => mockSecureStorageRepository.setHmacKey(any()),
        ).thenAnswer((_) async => const Success(true));

        when(
          () => mockUserRepository.fetchCurrentUser(),
        ).thenAnswer((_) async => Success(existingUser));

        when(
          () => mockUserRepository.create(any()),
        ).thenAnswer((_) async => const Failure('DB error'));

        // Act
        final result = await service.setupExistingUser(
          userId: 'user-1',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          'Failed to save user data locally',
        );
      },
    );
  });

  group('setupUser', () {
    test('delegates to setupNewUser when isNewUser is true', () async {
      // Arrange
      when(
        () => mockEncryptionService.createAesKey(),
      ).thenAnswer((_) async => 'test-key');
      when(
        () => mockEncryptionService.generateRecoveryCode(),
      ).thenReturn('ABCD-EFGH-IJKL-MNOP');
      when(
        () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
          any(),
          any(),
        ),
      ).thenAnswer((_) async => 'encrypted-key');
      when(
        () =>
            mockUserRepository.createUserWithRecoveryCode(any(), any(), any()),
      ).thenAnswer(
        (_) async => Success(
          AppUser(
            id: 'user-1',
            userName: 'Test User',
            isAnonymous: false,
            email: 'test@test.com',
            isDeleted: false,
            goldAmount: 0,
            expAmount: 0,
          ),
        ),
      );
      when(
        () => mockSecureStorageRepository.setEncryptionKey(any()),
      ).thenAnswer((_) async => const Success(true));
      when(
        () => mockSecureStorageRepository.setHmacKey(any()),
      ).thenAnswer((_) async => const Success(true));

      // Act
      final result = await service.setupUser(
        isNewUser: true,
        userId: 'user-1',
        email: 'test@test.com',
        userName: 'Test User',
        authMethod: EventAuthMethod.email,
      );

      // Assert
      expect(result, isA<Success<OAuthSignInOutcome>>());
      final outcome = (result as Success<OAuthSignInOutcome>).value;
      expect(outcome, isA<OAuthSignInNewUser>());
      expect(
        (outcome as OAuthSignInNewUser).recoveryCode,
        'ABCD-EFGH-IJKL-MNOP',
      );

      verify(
        () => mockSecureStorageRepository.setEncryptionKey('test-key'),
      ).called(1);
      verifyNever(() => mockUserRepository.fetchCurrentUser());
    });

    test(
      'returns OAuthSignInExistingUser when isNewUser is true but backend '
      'responds userAlreadyExists (Firebase pivot case)',
      () async {
        // Arrange
        final existingUser = AppUser(
          id: 'user-1',
          userName: 'Existing',
          isAnonymous: false,
          email: 'test@test.com',
          isDeleted: false,
          goldAmount: 50,
          expAmount: 25,
        );

        when(
          () => mockEncryptionService.createAesKey(),
        ).thenAnswer((_) async => 'test-key');
        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn('SHOULD-NOT-SURFACE');
        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        ).thenAnswer((_) async => 'encrypted-key');
        when(
          () => mockUserRepository.createUserWithRecoveryCode(
            any(),
            any(),
            any(),
          ),
        ).thenAnswer(
          (_) async => const Failure(
            'already exists',
            errorCode: ApiErrorCode.userAlreadyExists,
          ),
        );
        when(
          () => mockUserRepository.fetchHmacKey(),
        ).thenAnswer((_) async => const Success('fetched-hmac-key'));
        when(
          () => mockSecureStorageRepository.setHmacKey(any()),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockUserRepository.fetchCurrentUser(),
        ).thenAnswer((_) async => Success(existingUser));
        when(
          () => mockUserRepository.create(any()),
        ).thenAnswer((_) async => Success(existingUser));

        // Act
        final result = await service.setupUser(
          isNewUser: true,
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Existing',
          authMethod: EventAuthMethod.google,
        );

        // Assert
        expect(result, isA<Success<OAuthSignInOutcome>>());
        final outcome = (result as Success<OAuthSignInOutcome>).value;
        expect(outcome, isA<OAuthSignInExistingUser>());

        verifyNever(
          () => mockSecureStorageRepository.setEncryptionKey(any()),
        );
        verify(() => mockUserRepository.fetchCurrentUser()).called(1);
      },
    );

    test(
      'delegates to setupExistingUser and returns OAuthSignInExistingUser '
      'when isNewUser is false',
      () async {
        // Arrange
        final existingUser = AppUser(
          id: 'user-1',
          userName: 'Existing',
          isAnonymous: false,
          email: 'test@test.com',
          isDeleted: false,
          goldAmount: 50,
          expAmount: 25,
        );

        when(
          () => mockUserRepository.fetchHmacKey(),
        ).thenAnswer((_) async => const Success('fetched-hmac-key'));
        when(
          () => mockSecureStorageRepository.setHmacKey(any()),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockUserRepository.fetchCurrentUser(),
        ).thenAnswer((_) async => Success(existingUser));
        when(
          () => mockUserRepository.create(any()),
        ).thenAnswer((_) async => Success(existingUser));

        // Act
        final result = await service.setupUser(
          isNewUser: false,
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Existing',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Success<OAuthSignInOutcome>>());
        expect(
          (result as Success<OAuthSignInOutcome>).value,
          isA<OAuthSignInExistingUser>(),
        );

        verify(() => mockUserRepository.fetchCurrentUser()).called(1);
        verifyNever(() => mockEncryptionService.createAesKey());
        verifyNever(
          () => mockSecureStorageRepository.setEncryptionKey(any()),
        );
      },
    );
  });

  group('handleAccountLink', () {
    final anonUser = AppUser(
      id: 'user-1',
      userName: 'Anonymous User',
      isAnonymous: true,
      email: '',
      isDeleted: false,
      goldAmount: 0,
      expAmount: 0,
    );

    test(
      'reads existing encryption and HMAC keys from storage, '
      'sends both to backend, and returns recovery code',
      () async {
        // Arrange
        when(
          () => mockUserRepository.update(any()),
        ).thenAnswer((_) async => Success(anonUser));

        when(
          () => mockSecureStorageRepository.getEncryptionKey(),
        ).thenAnswer((_) async => const Success('existing-encryption-key'));

        when(
          () => mockSecureStorageRepository.getHmacKey(),
        ).thenAnswer((_) async => const Success('existing-hmac-key'));

        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn('AAAA-BBBB-CCCC-DDDD');

        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        ).thenAnswer((_) async => 'encrypted-key');

        when(
          () => mockUserRepository.createUserRemote(any(), any(), any()),
        ).thenAnswer((_) async => const Success(null));

        when(
          () => mockAuthRepository.getCurrentUserIdOrThrow(),
        ).thenReturn('user-1');

        // Act
        final result = await service.handleAccountLink(
          currentUser: anonUser,
          email: 'linked@test.com',
          userName: 'Linked User',
          linkMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Success<LinkAccountResult>>());
        final linkResult = (result as Success<LinkAccountResult>).value;
        expect(linkResult.recoveryCode, 'AAAA-BBBB-CCCC-DDDD');
        expect(linkResult.user.isAnonymous, false);
        expect(linkResult.user.email, 'linked@test.com');

        verify(
          () => mockUserRepository.createUserRemote(
            any(),
            'encrypted-key',
            'existing-hmac-key',
          ),
        ).called(1);
      },
    );

    test('returns Failure when HMAC key not found in storage', () async {
      // Arrange
      when(
        () => mockUserRepository.update(any()),
      ).thenAnswer((_) async => Success(anonUser));

      when(
        () => mockSecureStorageRepository.getEncryptionKey(),
      ).thenAnswer((_) async => const Success('existing-encryption-key'));

      when(
        () => mockSecureStorageRepository.getHmacKey(),
      ).thenAnswer((_) async => const Failure('Not found'));

      // Act
      final result = await service.handleAccountLink(
        currentUser: anonUser,
        email: 'linked@test.com',
        userName: 'Linked User',
        linkMethod: EventAuthMethod.email,
      );

      // Assert
      expect(result, isA<Failure<LinkAccountResult>>());
      expect((result as Failure).message, 'HMAC key not found');
      verifyNever(
        () => mockUserRepository.createUserRemote(any(), any(), any()),
      );
    });

    test(
      'rolls back local user to anonymous when remote creation fails',
      () async {
        // Arrange
        when(
          () => mockUserRepository.update(any()),
        ).thenAnswer((_) async => Success(anonUser));

        when(
          () => mockSecureStorageRepository.getEncryptionKey(),
        ).thenAnswer((_) async => const Success('existing-encryption-key'));

        when(
          () => mockSecureStorageRepository.getHmacKey(),
        ).thenAnswer((_) async => const Success('existing-hmac-key'));

        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn('AAAA-BBBB-CCCC-DDDD');

        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        ).thenAnswer((_) async => 'encrypted-key');

        when(
          () => mockUserRepository.createUserRemote(any(), any(), any()),
        ).thenAnswer((_) async => const Failure('Backend error'));

        // Act
        final result = await service.handleAccountLink(
          currentUser: anonUser,
          email: 'linked@test.com',
          userName: 'Linked User',
          linkMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Failure<LinkAccountResult>>());

        final captured = verify(
          () => mockUserRepository.update(captureAny()),
        ).captured;
        expect(captured.length, 2);

        final rolledBackUser = captured[1] as AppUser;
        expect(rolledBackUser.isAnonymous, true);
        expect(rolledBackUser.email, '');
      },
    );

    test(
      'returns Failure when encryption key not found in storage',
      () async {
        // Arrange
        when(
          () => mockUserRepository.update(any()),
        ).thenAnswer((_) async => Success(anonUser));

        when(
          () => mockSecureStorageRepository.getEncryptionKey(),
        ).thenAnswer((_) async => const Failure('Not found'));

        // Act
        final result = await service.handleAccountLink(
          currentUser: anonUser,
          email: 'linked@test.com',
          userName: 'Linked User',
          linkMethod: EventAuthMethod.email,
        );

        // Assert
        expect(result, isA<Failure<LinkAccountResult>>());
        expect((result as Failure).message, 'Encryption key not found');
        verifyNever(() => mockSecureStorageRepository.getHmacKey());
      },
    );
  });

  group('onboarding profile attachment', () {
    String onboardingJson({String? gender, int? birthYear}) {
      return jsonEncode({
        'focusAreas': <String>[],
        if (gender != null) 'gender': gender,
        if (birthYear != null) 'birthYear': birthYear,
      });
    }

    void stubNewUserHappyPath() {
      when(
        () => mockEncryptionService.createAesKey(),
      ).thenAnswer((_) async => 'test-key');
      when(
        () => mockEncryptionService.generateRecoveryCode(),
      ).thenReturn('ABCD-EFGH-IJKL-MNOP');
      when(
        () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
          any(),
          any(),
        ),
      ).thenAnswer((_) async => 'encrypted-key');
      when(
        () =>
            mockUserRepository.createUserWithRecoveryCode(any(), any(), any()),
      ).thenAnswer(
        (_) async => Success(
          AppUser(
            id: 'user-1',
            userName: 'Test',
            isAnonymous: false,
            email: 'test@test.com',
            isDeleted: false,
            goldAmount: 0,
            expAmount: 0,
          ),
        ),
      );
      when(
        () => mockSecureStorageRepository.setEncryptionKey(any()),
      ).thenAnswer((_) async => const Success(true));
      when(
        () => mockSecureStorageRepository.setHmacKey(any()),
      ).thenAnswer((_) async => const Success(true));
    }

    test(
      'setupNewUser attaches gender and birth year from prefs to the new user',
      () async {
        // Arrange
        when(
          () => mockSettingsRepository.getOnboardingProfile(),
        ).thenAnswer(
          (_) async =>
              Success(onboardingJson(gender: 'female', birthYear: 1995)),
        );
        stubNewUserHappyPath();

        // Act
        await service.setupNewUser(
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Test',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        final captured = verify(
          () => mockUserRepository.createUserWithRecoveryCode(
            captureAny(),
            any(),
            any(),
          ),
        ).captured;
        final attachedUser = captured.single as AppUser;
        expect(attachedUser.gender, OnboardingGender.female);
        expect(attachedUser.birthYear, 1995);
      },
    );

    test(
      'setupNewUser sets analytics user properties from the onboarding prefs',
      () async {
        // Arrange
        when(
          () => mockSettingsRepository.getOnboardingProfile(),
        ).thenAnswer(
          (_) async => Success(onboardingJson(gender: 'male', birthYear: 1988)),
        );
        stubNewUserHappyPath();

        // Act
        await service.setupNewUser(
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Test',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        verify(
          () => mockAnalyticsService.setUserProperty(
            name: AnalyticsConstants.userPropGender,
            value: 'male',
          ),
        ).called(1);
        verify(
          () => mockAnalyticsService.setUserProperty(
            name: AnalyticsConstants.userPropBirthYear,
            value: '1988',
          ),
        ).called(1);
      },
    );

    test(
      'setupNewUser does NOT set gender/birth_year analytics properties '
      'when onboarding prefs are empty',
      () async {
        // Arrange
        when(
          () => mockSettingsRepository.getOnboardingProfile(),
        ).thenAnswer((_) async => const Failure('No profile'));
        stubNewUserHappyPath();

        // Act
        await service.setupNewUser(
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Test',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        verifyNever(
          () => mockAnalyticsService.setUserProperty(
            name: AnalyticsConstants.userPropGender,
            value: any(named: 'value'),
          ),
        );
        verifyNever(
          () => mockAnalyticsService.setUserProperty(
            name: AnalyticsConstants.userPropBirthYear,
            value: any(named: 'value'),
          ),
        );
      },
    );

    test('setupNewUser clears onboarding prefs after success', () async {
      // Arrange
      when(
        () => mockSettingsRepository.getOnboardingProfile(),
      ).thenAnswer(
        (_) async => Success(onboardingJson(gender: 'female', birthYear: 2000)),
      );
      stubNewUserHappyPath();

      // Act
      await service.setupNewUser(
        userId: 'user-1',
        email: 'test@test.com',
        userName: 'Test',
        authMethod: EventAuthMethod.email,
      );

      // Assert
      verify(() => mockSettingsRepository.clearOnboardingProfile()).called(1);
    });

    test(
      'setupNewUser does NOT clear onboarding prefs when registration fails',
      () async {
        // Arrange
        when(
          () => mockSettingsRepository.getOnboardingProfile(),
        ).thenAnswer((_) async => const Failure('No profile'));
        when(
          () => mockEncryptionService.createAesKey(),
        ).thenAnswer((_) async => 'test-key');
        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn('ABCD-EFGH-IJKL-MNOP');
        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        ).thenAnswer((_) async => 'encrypted-key');
        when(
          () => mockUserRepository.createUserWithRecoveryCode(
            any(),
            any(),
            any(),
          ),
        ).thenAnswer((_) async => const Failure('Backend error'));
        when(
          () => mockAuthRepository.deleteAccount(),
        ).thenAnswer((_) async => const Success(null));

        // Act
        await service.setupNewUser(
          userId: 'user-1',
          email: 'test@test.com',
          userName: 'Test',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        verifyNever(() => mockSettingsRepository.clearOnboardingProfile());
      },
    );

    test(
      'setupExistingUser sets analytics user properties from the fetched user',
      () async {
        // Arrange
        final existingUser = AppUser(
          id: 'user-1',
          userName: 'Existing',
          isAnonymous: false,
          email: 'existing@test.com',
          isDeleted: false,
          goldAmount: 100,
          expAmount: 0,
          gender: OnboardingGender.other,
          birthYear: 1992,
        );
        when(
          () => mockUserRepository.fetchHmacKey(),
        ).thenAnswer((_) async => const Success('fetched-hmac-key'));
        when(
          () => mockSecureStorageRepository.setHmacKey(any()),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockUserRepository.fetchCurrentUser(),
        ).thenAnswer((_) async => Success(existingUser));
        when(
          () => mockUserRepository.create(any()),
        ).thenAnswer((_) async => Success(existingUser));

        // Act
        await service.setupExistingUser(
          userId: 'user-1',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        verify(
          () => mockAnalyticsService.setUserProperty(
            name: AnalyticsConstants.userPropGender,
            value: 'other',
          ),
        ).called(1);
        verify(
          () => mockAnalyticsService.setUserProperty(
            name: AnalyticsConstants.userPropBirthYear,
            value: '1992',
          ),
        ).called(1);
      },
    );

    test(
      'setupExistingUser clears any leftover onboarding prefs '
      '(prevents leaking into a future registration)',
      () async {
        // Arrange - fetched user has no demographic data
        final existingUser = AppUser(
          id: 'user-1',
          userName: 'Existing',
          isAnonymous: false,
          email: 'existing@test.com',
          isDeleted: false,
          goldAmount: 100,
          expAmount: 0,
        );
        when(
          () => mockUserRepository.fetchHmacKey(),
        ).thenAnswer((_) async => const Success('fetched-hmac-key'));
        when(
          () => mockSecureStorageRepository.setHmacKey(any()),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockUserRepository.fetchCurrentUser(),
        ).thenAnswer((_) async => Success(existingUser));
        when(
          () => mockUserRepository.create(any()),
        ).thenAnswer((_) async => Success(existingUser));

        // Act
        await service.setupExistingUser(
          userId: 'user-1',
          authMethod: EventAuthMethod.email,
        );

        // Assert
        verify(
          () => mockSettingsRepository.clearOnboardingProfile(),
        ).called(1);
      },
    );

    test(
      'handleAccountLink attaches gender and birth year, sets analytics, '
      'and clears prefs',
      () async {
        // Arrange
        final anonUser = AppUser(
          id: 'user-1',
          userName: 'Anon',
          isAnonymous: true,
          email: '',
          isDeleted: false,
          goldAmount: 0,
          expAmount: 0,
        );
        when(
          () => mockSettingsRepository.getOnboardingProfile(),
        ).thenAnswer(
          (_) async =>
              Success(onboardingJson(gender: 'female', birthYear: 1990)),
        );
        when(
          () => mockUserRepository.update(any()),
        ).thenAnswer((_) async => Success(anonUser));
        when(
          () => mockSecureStorageRepository.getEncryptionKey(),
        ).thenAnswer((_) async => const Success('existing-encryption-key'));
        when(
          () => mockSecureStorageRepository.getHmacKey(),
        ).thenAnswer((_) async => const Success('existing-hmac-key'));
        when(
          () => mockEncryptionService.generateRecoveryCode(),
        ).thenReturn('AAAA-BBBB-CCCC-DDDD');
        when(
          () => mockEncryptionService.encryptEncryptionKeyWithRecoveryCode(
            any(),
            any(),
          ),
        ).thenAnswer((_) async => 'encrypted-key');
        when(
          () => mockUserRepository.createUserRemote(any(), any(), any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockAuthRepository.getCurrentUserIdOrThrow(),
        ).thenReturn('user-1');

        // Act
        await service.handleAccountLink(
          currentUser: anonUser,
          email: 'linked@test.com',
          userName: 'Linked',
          linkMethod: EventAuthMethod.email,
        );

        // Assert
        final captured = verify(
          () => mockUserRepository.update(captureAny()),
        ).captured;
        final updatedUser = captured.first as AppUser;
        expect(updatedUser.gender, OnboardingGender.female);
        expect(updatedUser.birthYear, 1990);

        verify(
          () => mockAnalyticsService.setUserProperty(
            name: AnalyticsConstants.userPropGender,
            value: 'female',
          ),
        ).called(1);
        verify(
          () => mockAnalyticsService.setUserProperty(
            name: AnalyticsConstants.userPropBirthYear,
            value: '1990',
          ),
        ).called(1);
        verify(
          () => mockSettingsRepository.clearOnboardingProfile(),
        ).called(1);
      },
    );
  });
}
