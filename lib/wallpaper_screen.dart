import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wallpaper_app/cubits/wallpaper_cubit.dart';
import 'package:wallpaper_app/cubits/wallpaper_states.dart';

class WallpaperScreen extends StatelessWidget {
  final TextEditingController searchController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WallpaperCubit,WallpaperStates>(builder: (context,state){
        if(state is WallpaperLoadingStates){
          return Center(child: CircularProgressIndicator(),);
        }
        else if(state is WallpaperLoadedStates){
          return Column(
            children: [
              TextField(
                onChanged: (value){
                  context.read<WallpaperCubit>().getData(query: value);

                },
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search",
                  suffixIcon: IconButton(onPressed: (){
                    context.read<WallpaperCubit>().getData(query: searchController.text.trim());
                  }, icon: Icon(Icons.search))
                ),
              ),
              Expanded(
                child: ListView.builder(itemBuilder: (context,index){
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 200,
                      width: 200,
                      child: Image.network(state.wallpaperModel.photos![index].src!.portrait.toString()),
                    ),
                  );
                },itemCount: state.wallpaperModel.photos!.length,scrollDirection: Axis.horizontal,),
              ),
            ],
          );
        }
        else if(state is WallpaperErrorStates){
          return Center(child: Text(state.error),);
        }
        return Center(child: Text("No Data Found!!"),);
      }),
    );
  }
}
