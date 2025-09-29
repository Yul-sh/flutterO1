class ThemeState {
  final bool isDarkMode;
  final String userName;

  const ThemeState({
    required this.isDarkMode,
    required this.userName,
  });

  ThemeState copyWith({
    bool? isDarkMode,
    String? userName,
  }) {
    return ThemeState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      userName: userName ?? this.userName,
    );
  }
}
