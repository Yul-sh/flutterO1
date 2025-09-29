import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme_state.dart';
import '../services/shared_preferences_service.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final SharedPreferencesService _prefsService;

  ThemeCubit(this._prefsService)
      : super(const ThemeState(
          isDarkMode: false,
          userName: '',
        )) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final isDarkMode = await _prefsService.getThemeMode();
    final userName = await _prefsService.getUserName();

    emit(state.copyWith(
      isDarkMode: isDarkMode,
      userName: userName,
    ));
  }

  Future<void> toggleTheme(bool isDark) async {
    await _prefsService.saveThemeMode(isDark);
    emit(state.copyWith(isDarkMode: isDark));
  }

  Future<void> updateUserName(String name) async {
    await _prefsService.saveUserName(name);
    emit(state.copyWith(userName: name));
  }
}
