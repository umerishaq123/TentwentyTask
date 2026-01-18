import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tentwentytask/core/config/dependency_injection/dependency_injection.dart';
import 'package:tentwentytask/core/constants/end_point.dart';
import 'package:tentwentytask/core/utils/network/dio_client.dart';


abstract class WatchUpcommingMoviesServices {
  Future<Either> fetchUpcommingMovies(String? param);
}

class UpcommingMoviesServicesImpl extends WatchUpcommingMoviesServices {
  @override
  Future<Either> fetchUpcommingMovies(String? param) async {
    try {
      var response = await sl<DioClient>().get(
        EndPoint.upcommingMovies,
        queryParameters: {if (param != null) 'api_key': param},
      );
      print(":::: end point is here:${EndPoint.upcommingMovies}");
      return Right(response);
    } on DioException catch (e) {
      return Left(e.response!);
    }
  }
}
