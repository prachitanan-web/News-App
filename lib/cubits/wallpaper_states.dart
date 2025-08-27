import 'package:wallpaper_app/wallpaper_model.dart';

abstract class WallpaperStates {}

class WallpaperInitialStates extends WallpaperStates {}

class WallpaperLoadingStates extends WallpaperStates {}

class WallpaperLoadedStates extends WallpaperStates {
  final WallpaperModel wallpaperModel;
  WallpaperLoadedStates({required this.wallpaperModel});
}

class WallpaperErrorStates extends WallpaperStates {
  final String error;
  WallpaperErrorStates({required this.error});
}
