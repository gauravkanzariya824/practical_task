import 'package:demo_task/ui/audio_list/bloc/audio_bloc.dart';
import 'package:demo_task/ui/audio_list/ui/episode_details_screen.dart';
import 'package:demo_task/ui/theme/bloc/theme_bloc.dart';
import 'package:demo_task/ui/theme/bloc/theme_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeBloc()),
        BlocProvider(create: (context) => AudioBloc()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          return Sizer(
            builder: (context, orientation, screenType) {
              return MaterialApp(
                theme: state.isDarkMode
                    ? ThemeData(
                        brightness: Brightness.dark,
                        primaryColor: const Color(0xFFFF0000),
                      )
                    : ThemeData.light(),
                home: const EpisodeDetailsScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
