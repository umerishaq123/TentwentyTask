import 'package:get_it/get_it.dart';
import 'package:tentwentytask/core/config/environment.dart';
import 'package:tentwentytask/core/utils/network/dio_client.dart';
import 'package:tentwentytask/features/watch/data/repositories/watch_repo_impl.dart';
import 'package:tentwentytask/features/watch/data/sources/watch_upcomming_movies_services.dart';
import 'package:tentwentytask/features/watch/domain/repositories/watch_repository.dart';
import 'package:tentwentytask/features/watch/domain/use_cases/upcomming_movies_usecase.dart';

final sl = GetIt.instance;
void setupServiceLocator() {
  sl.registerSingleton<DioClient>(
    DioClient(Environment.baseUrl, trustSelfSigned: false),
  );

  /// Services
  sl.registerSingleton<WatchUpcommingMoviesServices>(
    UpcommingMoviesServicesImpl(),
  );

  /// Repositories
  sl.registerSingleton<WatchRepository>(WatchRepositoryImpl());

  /// Use cases
  sl.registerSingleton<UpcommingMoviesUsecase>(UpcommingMoviesUsecase());
}

void resetServiceLocator() {
  sl.reset(dispose: true).then((_) {
    setupServiceLocator();
  });
}
