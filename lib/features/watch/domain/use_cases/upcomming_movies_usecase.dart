import 'package:dartz/dartz.dart';
import 'package:tentwentytask/core/config/dependency_injection/dependency_injection.dart';
import 'package:tentwentytask/core/use_case/use_case.dart';

import 'package:tentwentytask/features/watch/domain/repositories/watch_repository.dart';

class UpcommingMoviesUsecase extends UseCase<Either,String>{
  @override
  Future<Either> call({String? param}) {
    return sl<WatchRepository>().fetchUpcommingMovies(param);
  }
}