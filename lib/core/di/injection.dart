import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  // External SDK instances (injected so services stay mockable)
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  // Data layer (added in Phase 2)
  // sl.registerLazySingleton<AppDatabase>(() => AppDatabase());
  // sl.registerLazySingleton<IssueRepository>(() => IssueRepository(sl()));

  // Services (added per feature)
  // sl.registerLazySingleton<AuthService>(() => AuthService(sl()));
  // sl.registerLazySingleton<BiometricService>(() => BiometricService());

  // BLoCs are NOT registered here. They're created by BlocProvider on
  // each screen and receive their dependencies via sl<T>().
}