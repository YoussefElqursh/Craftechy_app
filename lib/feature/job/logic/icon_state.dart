part of 'icon_cubit.dart';

class IconState {
  final List<String> icons;
  final String? selectedIcon;
  final bool isLoading;

  const IconState({
    this.icons = const [],
    this.selectedIcon,
    this.isLoading = false,
  });

  IconState copyWith({
    List<String>? icons,
    String? selectedIcon,
    bool? isLoading,
  }) {
    return IconState(
      icons: icons ?? this.icons,
      selectedIcon: selectedIcon ?? this.selectedIcon,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
