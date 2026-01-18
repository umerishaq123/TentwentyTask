import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tentwentytask/core/constants/colors.dart';
import 'package:tentwentytask/core/constants/images.dart';
import 'package:tentwentytask/features/bottom_navigation_bar/presentation/bloc/bottom_navigation_bar_bloc.dart';
import 'package:tentwentytask/features/bottom_navigation_bar/presentation/bloc/bottom_navigation_bar_event.dart';
import 'package:tentwentytask/features/bottom_navigation_bar/presentation/bloc/bottom_navigation_bar_state.dart';
import 'package:tentwentytask/features/watch/presentation/watch_screen.dart';

class BottomNavigationBarScreen extends StatelessWidget {
  BottomNavigationBarScreen({super.key});

  // Screens for each bottom nav tab
  final List<Widget> _pages = [
    const Center(child: Text("Dashboard")),
    WatchScreen(),
    const Center(child: Text("Music Library")),
    const Center(child: Text("Menu")),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavigationBarBloc, BottomNavigationBarState>(
      builder: (BuildContext context, BottomNavigationBarState state) {
        return Scaffold(
          bottomNavigationBar: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: BottomNavigationBar(
                backgroundColor: AppColors.primaryColor,
                selectedItemColor: AppColors.whiteColor,
                unselectedItemColor: Colors.white70,
                currentIndex: state.selectedIndex ?? 0,
                type: BottomNavigationBarType.fixed,
                onTap: (index) {
                  context.read<BottomNavigationBarBloc>().add(
                    ChangeBottomNavigationIndex(index: index),
                  );
                },
                items: [
                  BottomNavigationBarItem(
                    icon: Image.asset(
                      AppImages.dashboardIcon,
                      width: 18,
                      height: 18,
                      color: state.selectedIndex == 0
                          ? AppColors.whiteColor
                          : AppColors.darkGreyColor,
                    ),
                    label: 'Dashboard',
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset(
                      AppImages.watchIcon,
                      color: state.selectedIndex == 1
                          ? AppColors.whiteColor
                          : AppColors.darkGreyColor,

                      width: 18,
                      height: 18,
                    ),
                    label: 'Watch',
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset(
                      AppImages.mediaLibraryIcon,
                      color: state.selectedIndex == 2
                          ? AppColors.whiteColor
                          : AppColors.darkGreyColor,

                      width: 18,
                      height: 18,
                    ),
                    label: 'Media Library',
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset(
                      AppImages.menuIcon,
                      color: state.selectedIndex == 3
                          ? AppColors.whiteColor
                          : AppColors.darkGreyColor,
                      width: 18,
                      height: 18,
                    ),
                    label: 'Menu',
                  ),
                ],
              ),
            ),
          ),

          body: _pages[state.selectedIndex ?? 0],
        );
      },
    );
  }
}
