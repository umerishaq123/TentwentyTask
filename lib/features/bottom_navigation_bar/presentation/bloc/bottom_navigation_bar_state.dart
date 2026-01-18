import 'package:equatable/equatable.dart';
import 'package:tentwentytask/core/utils/enums/state_type_enum.dart';
 class BottomNavigationBarState  extends Equatable{



final int? selectedIndex;

 BottomNavigationBarState({this.selectedIndex=0,});

 BottomNavigationBarState copyWith({int? selectedIndex,}){
  return BottomNavigationBarState(selectedIndex:selectedIndex ?? this.selectedIndex,);
 }

  @override
  List<Object?> get props => [
   selectedIndex,

  
  ];
}