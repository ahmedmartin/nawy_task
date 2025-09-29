import 'package:clean_architecture_posts_app/explre/presentation/widgets/apartment_widget.dart';
import 'package:clean_architecture_posts_app/favorite/presentation/cubit/apartment_local_storage_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {

  late final ApartmentLocalStorageCubit cubit;

  @override
  void initState() {
    final GetIt getIt = GetIt.instance;
    cubit = getIt<ApartmentLocalStorageCubit>();
    cubit.getAllApartment();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite'),
        centerTitle: false,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[300],
      body: BlocBuilder<ApartmentLocalStorageCubit, ApartmentLocalStorageState>(
        bloc: cubit,
        builder: (context, state) {
          if (state is GetAllApartmentState) {
            if (state.apartments.isEmpty) {
              return const Center(
                child: Icon(
                  Icons.favorite,
                  size: 150,
                  color: Colors.blue,
                ),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: ListView.separated(
                  itemCount: state.apartments.length,
                  itemBuilder: (context, index) => ApartmentWidget(
                    apartment: state.apartments[index],
                  ),
                  separatorBuilder: (context, index) => const SizedBox(
                    height: 10,
                  ),
                ),
              );
            }
          }else{
            return const SizedBox();
          }
        },
      ),
    );
  }
}
