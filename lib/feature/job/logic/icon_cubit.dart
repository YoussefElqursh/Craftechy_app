import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'icon_state.dart';

class IconCubit extends Cubit<IconState> {
  IconCubit() : super(const IconState());

  final List<String> _defaultIcons = [
    // web
    'assets/icon/wb1.svg',
    'assets/icon/wb2.svg',
    'assets/icon/wb3.svg',
    'assets/icon/wb4.svg',
    // quality
    'assets/icon/qt1.svg',
    'assets/icon/qt2.svg',
    'assets/icon/qt3.svg',
    'assets/icon/qt4.svg',
    // management
    'assets/icon/ad2.svg',
    'assets/icon/ad3.svg',
    'assets/icon/ma1.svg',
    //
  ];

  Future<void> loadIcons() async {
    emit(state.copyWith(isLoading: true));
    final prefs = await SharedPreferences.getInstance();
    final savedIcon = prefs.getString('selected_icon');
    emit(state.copyWith(
      icons: _defaultIcons,
      selectedIcon: savedIcon ?? _defaultIcons.first,
      isLoading: false,
    ));
  }

  Future<void> selectIcon(String iconPath) async {
    emit(state.copyWith(selectedIcon: iconPath));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_icon', iconPath);
  }
}
