

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tentwentytask/features/bottom_navigation_bar/presentation/bottom_navigation_bar.dart';
import 'package:tentwentytask/features/get_tickets/presentation/get_ticket_screen.dart';
import 'package:tentwentytask/features/watch/presentation/movie_detail_screen.dart';
import 'package:tentwentytask/features/watch/presentation/search_screen.dart';
import 'package:tentwentytask/routes/go_route_map.dart';
import 'package:tentwentytask/routes/routes_name.dart';



final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  initialLocation: '/bottomNavigationBar',
  routes: List<GoRoute>.from(
    appRoutes.map((routeData) => mapRoute(routeData)),
  ),
  navigatorKey: navigatorKey,
);

List<Map<String, dynamic>> appRoutes = [
{
 'path': RoutesName.bottomNavigationBar,
  "screen": (context,state){
return BottomNavigationBarScreen();
  },
  'requiresAuth': false,
},


{
 'path': RoutesName.movieDetail,
 
  "screen": (context,state){
    final data = state.extra;
return MovieDetailScreen(moviesData: data["moviesData"],);
  },
  'requiresAuth': false,
},

{
 'path': RoutesName.searchScreen,
 
  "screen": (context,state){
    final data = state.extra;
return SearchScreen(moviesList: data["moviesList"],);
  },
  'requiresAuth': false,
},
{
 'path': RoutesName.getTicketScreen,
  "screen": (context,state){
return GetTicketScreen();
  },
  'requiresAuth': false,
},

];
