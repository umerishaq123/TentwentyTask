abstract class BottomNavigationBarEvent {}

class ChangeBottomNavigationIndex extends BottomNavigationBarEvent{
  final int index;
  ChangeBottomNavigationIndex({required this.index});
}