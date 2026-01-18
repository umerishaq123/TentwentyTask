import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:tentwentytask/core/config/dependency_injection/dependency_injection.dart';
import 'package:tentwentytask/features/bottom_navigation_bar/presentation/bloc/bottom_navigation_bar_bloc.dart';
import 'package:tentwentytask/features/bottom_navigation_bar/presentation/bottom_navigation_bar.dart';
import 'package:tentwentytask/features/watch/presentation/bloc/watch_bloc.dart';
import 'package:tentwentytask/routes/routes.dart';

Future<void> main() async {
    WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");
    setupServiceLocator();
  runApp(const MyApp());
   
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
      final mediaQueryData = MediaQuery.of(context);
    return MultiBlocProvider(providers: [
     BlocProvider<BottomNavigationBarBloc>(create: (context) => BottomNavigationBarBloc()),
        BlocProvider<WatchBloc>(create: (context) => WatchBloc()),
    ], 
    child:  MaterialApp.router(
      debugShowCheckedModeBanner: false,
       routerConfig: appRouter,
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
        builder: (context, child) {
              final scale = mediaQueryData.textScaler.clamp(
                minScaleFactor: 0.7,
                maxScaleFactor: 0.9,
              );
              return MediaQuery(
                data: mediaQueryData.copyWith(
                  textScaler: scale,
                  devicePixelRatio: 1.0,
                ),
                child: child!,
              );
            },
    ));
    
  }
}


