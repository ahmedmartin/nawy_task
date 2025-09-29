import 'package:clean_architecture_posts_app/explre/presentation/bloc/search_result/search_result_cubit.dart';
import 'package:clean_architecture_posts_app/explre/presentation/widgets/apartment_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  late final SearchResultCubit resultCubit;

  @override
  void initState() {
    final GetIt getIt = GetIt.instance;
    resultCubit = getIt<SearchResultCubit>();
    resultCubit.getSearchResult();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Results'),
        centerTitle: false,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[300],
      body: BlocBuilder<SearchResultCubit, SearchResultState>(
        bloc: resultCubit,
        builder: (context, state) {
          if(state is SearchResultLoading){
            return const Center(child: CircularProgressIndicator(),);
          }else if(state is SearchResultFailure){
            return Text(state.message);
          }else if(state is SearchResultLoaded){
            return Padding(
              padding: const EdgeInsets.only(top: 10),
              child: ListView.separated(
                itemCount: state.apartments.length,
                itemBuilder: (context, index) => ApartmentWidget(apartment:state.apartments[index] ,), separatorBuilder: (context, index) =>  const SizedBox(height: 10,), ),
            );
          }else{
            return const SizedBox();
          }
        },
      ),
    );
  }
}
