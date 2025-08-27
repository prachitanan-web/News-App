import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wallpaper_app/cubits/wallpaper_states.dart';
import 'package:http/http.dart' as http;
import 'package:wallpaper_app/wallpaper_model.dart';

class WallpaperCubit extends Cubit<WallpaperStates> {
  WallpaperCubit() : super(WallpaperInitialStates());

  getData({required String query}) async {
    try {
      emit(WallpaperLoadingStates());
      final response = await http.get(
        Uri.parse("https://api.pexels.com/v1/search?query=$query&per_page=100"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization':
              "8EFKbIBxHRcParwzPqtwtmVJ55VM58sdUyNHjA8ZPALx7yQVYR1PkjeE",
        },
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final wallpaperModel = WallpaperModel.fromJson(data);
        emit(WallpaperLoadedStates(wallpaperModel: wallpaperModel));
      }
    } catch (ex) {
      emit(WallpaperErrorStates(error: ex.toString()));
    }
  }
}
