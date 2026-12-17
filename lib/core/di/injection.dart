import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../data/local/app_database.dart';
import '../../data/repositories/issue_repository.dart';
import '../../data/services/auth_service.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  // External SDK instances (injected so services stay mockable)
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  // Data layer
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase());
  sl.registerLazySingleton<IssueRepository>(
        () => IssueRepository(sl<AppDatabase>().issueDao),
  );

  // Services (added per feature)
  // Services
  sl.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn.instance);
  sl.registerLazySingleton<AuthService>(
        () => AuthService(sl<FirebaseAuth>(), sl<GoogleSignIn>()),
  );
  await sl<AuthService>().init();
  // sl.registerLazySingleton<BiometricService>(() => BiometricService());

  // BLoCs are NOT registered here. They're created by BlocProvider on
  // each screen and receive their dependencies via sl<T>().
}