import 'package:dartz/dartz.dart';
import 'package:tentwentytask/features/watch/data/models/upcomming_movies_response_model.dart';

abstract class WatchRepository {

  Future<Either> fetchUpcommingMovies(String? upcomingMoviesResponse);
}