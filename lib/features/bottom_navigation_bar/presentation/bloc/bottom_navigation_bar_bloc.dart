import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tentwentytask/core/utils/custom_snack_bar_widget.dart';
import 'package:tentwentytask/features/bottom_navigation_bar/presentation/bloc/bottom_navigation_bar_event.dart';
import 'package:tentwentytask/features/bottom_navigation_bar/presentation/bloc/bottom_navigation_bar_state.dart';

class BottomNavigationBarBloc
    extends Bloc<BottomNavigationBarEvent, BottomNavigationBarState> {
  BottomNavigationBarBloc() : super(BottomNavigationBarState()) {
    on<ChangeBottomNavigationIndex>(_onIndexChange);
  }

  void _onIndexChange(
    ChangeBottomNavigationIndex event,
    Emitter<BottomNavigationBarState> emit,
  ) {
    try {
      emit(state.copyWith(selectedIndex: event.index));
    } catch (e) {
      showCustomSnackBar(message: e.toString(), status: "Error");
    }
  }
}
