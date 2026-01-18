import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tentwentytask/core/config/dependency_injection/dependency_injection.dart';
import 'package:tentwentytask/core/utils/enums/error_message_enum.dart';
import 'package:tentwentytask/core/utils/error_parser.dart';
import 'package:tentwentytask/features/watch/data/models/upcomming_movies_response_model.dart';
import 'package:tentwentytask/features/watch/data/sources/watch_upcomming_movies_services.dart';
import 'package:tentwentytask/features/watch/domain/repositories/watch_repository.dart';

class WatchRepositoryImpl extends WatchRepository {
  @override
  Future<Either> fetchUpcommingMovies(String? param) async{
    Either result = await sl<WatchUpcommingMoviesServices>().fetchUpcommingMovies(param);
    return result.fold(
            (error){
      if (error is Response<dynamic>) {
        if (error.statusCode == 403) {
          return const Left("Something went wrong");
        }
        final message = parseApiError(error);
        return Left(message);
      } else {
        return const Left("Something went wrong.");
      }
    }, (data) async {
      UpcomingMoviesResponse upcommingMoviesResponse = UpcomingMoviesResponse.fromJson(data);
      if (upcommingMoviesResponse.results?.isNotEmpty==true) {
        return Right(upcommingMoviesResponse);
      } else {
        return Left(upcommingMoviesResponse.error?.statusMessage);
      }
    });
  }
  }
