import 'package:bloc/bloc.dart';
import 'package:demo_task/ui/theme/bloc/theme_event.dart';
import 'package:demo_task/ui/theme/bloc/theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(ThemeState(isDarkMode: false)) {
    on<ToggleTheme>((event, emit) {
      emit(ThemeState(isDarkMode: !state.isDarkMode));
    });
  }
}
