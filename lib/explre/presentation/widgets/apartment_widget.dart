import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';
import 'package:clean_architecture_posts_app/favorite/presentation/cubit/apartment_local_storage_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class ApartmentWidget extends StatefulWidget {
  final Apartment apartment;

  const ApartmentWidget({super.key, required this.apartment});

  @override
  State<ApartmentWidget> createState() => _ApartmentWidgetState();
}

class _ApartmentWidgetState extends State<ApartmentWidget> {
  late final ApartmentLocalStorageCubit apartmentLocalStorageCubit;

  @override
  void initState() {
    final GetIt getIt = GetIt.instance;
    apartmentLocalStorageCubit = getIt<ApartmentLocalStorageCubit>();
    apartmentLocalStorageCubit.checkApartment(widget.apartment.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            widget.apartment.image,
            width: MediaQuery.of(context).size.width,
            height: 150,
            cacheHeight: MediaQuery.of(context).size.width.toInt(),
            cacheWidth: 150,
            errorBuilder: (context, error, stackTrace) => const Padding(
              padding: EdgeInsets.all(10),
              child: Center(
                child: Icon(
                  Icons.error,
                  color: Colors.red,
                ),
              ),
            ),
            fit: BoxFit.fill,
          ),
          ListTile(
            title: Text(
              widget.apartment.propertyType.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Text(widget.apartment.finishing,
                style: const TextStyle(color: Colors.grey, fontSize: 18)),
          ),
          ListTile(
            title: Text(
              '${widget.apartment.currency} ${widget.apartment.maxPrice.toString()}',
              style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            trailing: BlocBuilder<ApartmentLocalStorageCubit, ApartmentLocalStorageState>(
              bloc: apartmentLocalStorageCubit,
              builder: (context, state) {
                late IconData icon ;
                if(state is CheckApartmentState){
                 icon = state.check? Icons.favorite:Icons.favorite_border;
                }else if (state is AddApartmentState){
                  icon = Icons.favorite;
                }else if(state is DeleteApartmentState){
                  icon = Icons.favorite_border;
                }
                return GestureDetector(
                  child: Icon(
                      icon,
                    color: Colors.blue[300],
                  ),
                  onTap: () {
                    if(icon == Icons.favorite){
                      apartmentLocalStorageCubit.deleteApartment(widget.apartment.id);
                    }else{
                      apartmentLocalStorageCubit.addApartment(widget.apartment);
                    }
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              '${widget.apartment.developer.name} - ${widget.apartment.area.name}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              textAlign: TextAlign.start,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Text(
              widget.apartment.name,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.bed_outlined,
                    color: Colors.blueGrey[700],
                    size: 35,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    widget.apartment.numberOfBedrooms.toString(),
                    style: TextStyle(color: Colors.blueGrey[700], fontSize: 18),
                  )
                ],
              ),
              const SizedBox(
                width: 25,
              ),
              Row(
                children: [
                  Icon(
                    Icons.bathtub_outlined,
                    color: Colors.blueGrey[700],
                    size: 30,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    widget.apartment.numberOfBathrooms.toString(),
                    style: TextStyle(color: Colors.blueGrey[700], fontSize: 18),
                  )
                ],
              ),
              const SizedBox(
                width: 25,
              ),
              Row(
                children: [
                  Icon(
                    Icons.aspect_ratio_outlined,
                    color: Colors.blueGrey[700],
                    size: 30,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    '${widget.apartment.maxUnitArea.toString()} - ${widget.apartment.maxUnitArea.toString()} m',
                    style: TextStyle(color: Colors.blueGrey[700], fontSize: 16),
                  )
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 25,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.blue.shade700, width: 2)),
                child: Row(
                  children: [
                    Icon(
                      Icons.videocam,
                      color: Colors.blue.shade700,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      'ZOOM',
                      style: TextStyle(
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.blue.shade700, width: 2)),
                child: Row(
                  children: [
                    Icon(
                      Icons.phone,
                      color: Colors.blue.shade700,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      'Call',
                      style: TextStyle(
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.blue.shade700, width: 2)),
                child: Row(
                  children: [
                    Icon(
                      Icons.wechat_outlined,
                      color: Colors.blue.shade700,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      'Whatsapp',
                      style: TextStyle(
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
