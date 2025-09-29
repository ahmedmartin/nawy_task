import 'package:clean_architecture_posts_app/explre/presentation/bloc/filter/filter_cubit.dart';
import 'package:clean_architecture_posts_app/explre/presentation/pages/result_page.dart';
import 'package:clean_architecture_posts_app/explre/presentation/widgets/auto_complete_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  late final FilterCubit filterCubit;
  String price = 'Any';
  late RangeValues bedRangeValue ;
  late RangeValues bathRangeValue ;
  

  @override
  void initState() {
    final GetIt getIt = GetIt.instance;
    filterCubit = getIt<FilterCubit>();
    filterCubit.getAllFilters();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        centerTitle: false,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding:
            const EdgeInsets.only(right: 10, left: 10, top: 20, bottom: 10),
        child: Column(
          children: [
            const AutoCompleteTextField(),
            
            const SizedBox(
              height: 10,
            ),
            
            BlocConsumer<FilterCubit, FilterState>(
              bloc: filterCubit,
              builder: (context, state) {
                if (state is FilterLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is FilterFailure) {
                  return Center(child: Text(state.message));
                } else if (state is FilterLoaded) {
                  return Column(
                    children: [
                      ListTile(
                        title: const Text('price'),
                        subtitle: Text(
                          price,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.black,
                        ),
                        onTap: () => onTapPrice(state.filters.priceList),
                      ),
                      ListTile(
                        title: const Text('Bed Rooms',style: TextStyle(color: Colors.black,fontSize: 16),),
                        trailing: Text('${bedRangeValue.start.round()} ~ ${bedRangeValue.end.round()}',style: const TextStyle(fontSize: 16),),
                      ),
                      RangeSlider(
                        min: state.filters.minBedrooms.toDouble(),
                        max: state.filters.maxBedrooms.toDouble(),
                        divisions: state.filters.maxBedrooms-1,
                        activeColor: Colors.blue[600],
                        labels: RangeLabels(bedRangeValue.start.round().toString(), bedRangeValue.end.round().toString()),
                        onChanged: (value) {
                           setState(() {
                          bedRangeValue = value;
                          });
                        },
                        values:bedRangeValue,
                      ),

                      ListTile(
                        title: const Text('Bath Rooms',style: TextStyle(color: Colors.black,fontSize: 16),),
                        trailing: Text('${bathRangeValue.start.round()} ~ ${bathRangeValue.end.round()}',style: const TextStyle(fontSize: 16),),
                      ),
                      RangeSlider(
                        min: state.filters.minBathrooms.toDouble(),
                        max: state.filters.maxBathrooms.toDouble(),
                        divisions: state.filters.maxBathrooms-1,
                        activeColor: Colors.blue[600],
                        labels: RangeLabels(bathRangeValue.start.round().toString(), bathRangeValue.end.round().toString()),
                        onChanged: (value) {
                           setState(() {
                          bathRangeValue = value;
                          });
                        },

                        values:bathRangeValue,
                      ),
                    ],
                  );
                } else {
                  return const SizedBox();
                }
              }, listener: (BuildContext context, FilterState state) { 
                if (state is FilterLoaded) {
                  bedRangeValue = RangeValues(state.filters.minBedrooms.toDouble(), state.filters.maxBedrooms.toDouble());
                  bathRangeValue = RangeValues(state.filters.minBathrooms.toDouble(), state.filters.maxBathrooms.toDouble());
                }
               },
            ),
            const SizedBox(height: 20,),
            GestureDetector(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue[600],
                  borderRadius: BorderRadius.circular(10)
                ),
                child: const Text('Show Result',style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.bold,),),
              ),
              onTap: () {
                //TODO   hint
                // i should pass parameters here to get selected results 
                //but the endpoint is just json file don't take any parameters
                //so i didn't pass parameters to next page
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ResultPage(),));
              },
            )
          ],
        ),
      ),
    );
  }

  onTapPrice(List<int> priceList) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose Price'),
        content: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: ListView.separated(
            itemCount: priceList.length,
            itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(top: 5),
                child: ListTile(
                  title: Text(
                    priceList[index].toString(),
                    style: const TextStyle(fontSize: 18),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios_outlined),
                  onTap: () {
                    price = priceList[index].toString();
                    Navigator.pop(context);
                    setState(() {});
                  },
                )),
            separatorBuilder: (BuildContext context, int index) =>
                const Divider(),
          ),
        ),
      ),
    );
  }
}
