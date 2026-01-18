import 'package:equatable/equatable.dart';
import 'package:tentwentytask/core/utils/enums/state_type_enum.dart';
import 'package:tentwentytask/features/watch/data/models/upcomming_movies_response_model.dart';

class WatchState extends Equatable {
  StateType? stateType;
  String? type;
  String? message;
  final UpcomingMoviesResponse? upcomingMoviesResponse;

  WatchState({
    this.upcomingMoviesResponse,
    this.stateType = StateType.initial,
    this.type = "",
    this.message=""
  });

  WatchState copyWith({
    StateType? stateType,
    UpcomingMoviesResponse? upcomingMoviesResponse,
    String? type,
    String? message
  }) {
    return WatchState(
      stateType: stateType ?? this.stateType,
      upcomingMoviesResponse:
          upcomingMoviesResponse ?? this.upcomingMoviesResponse,
      type: type ?? this.type,
      message: message ?? this.message
    );
  }

  @override
  List<Object?> get props => [stateType, upcomingMoviesResponse, type,message];
}
