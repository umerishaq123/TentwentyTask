import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tentwentytask/core/config/dependency_injection/dependency_injection.dart';
import 'package:tentwentytask/core/config/environment.dart';
import 'package:tentwentytask/core/utils/custom_snack_bar_widget.dart';
import 'package:tentwentytask/core/utils/enums/state_type_enum.dart';
import 'package:tentwentytask/features/watch/domain/use_cases/upcomming_movies_usecase.dart';
import 'package:tentwentytask/features/watch/presentation/bloc/watch_event.dart';
import 'package:tentwentytask/features/watch/presentation/bloc/watch_state.dart';

class WatchBloc extends Bloc<WatchEvent,WatchState>{
  WatchBloc():super(WatchState()){
on<FetchUpcommingMovies>(_fetchUpcommingMovies);
  }

  Future<void> _fetchUpcommingMovies(FetchUpcommingMovies event,Emitter<WatchState> emit)async{
     String type="upcomming_movies";
    try{
     
emit(state.copyWith(stateType: StateType.loading,type: type));

String apiKey=Environment.movieApiKey;

var data=await sl<UpcommingMoviesUsecase>().call(param: apiKey);
data.fold(
  (onFailure){
    emit(state.copyWith(stateType: StateType.failure,type: type,message: onFailure));
  },
  (data){
    print(":::: the response of upcomming movies is here:${data}");
    emit(state.copyWith(stateType: StateType.success,type: type,upcomingMoviesResponse: data));
  }
);

    }catch(e){
      print(":::: the error is here:${e.toString()}");
          emit(state.copyWith(stateType: StateType.failure,type: type,upcomingMoviesResponse: null,message: e.toString()));

// showCustomSnackBar(message: "Error:${e.toString()}",status: "Error",context: context);
    }
  }
}