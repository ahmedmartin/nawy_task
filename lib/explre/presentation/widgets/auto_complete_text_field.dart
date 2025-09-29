import 'package:clean_architecture_posts_app/explre/presentation/bloc/area/area_cubit.dart';
import 'package:clean_architecture_posts_app/explre/presentation/bloc/compound/compound_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class AutoCompleteTextField extends StatefulWidget {
  const AutoCompleteTextField({super.key});

  @override
  State<AutoCompleteTextField> createState() => _AutoCompleteTextFieldState();
}

class _AutoCompleteTextFieldState extends State<AutoCompleteTextField> {
  final List<String> _options = [];

  late final CompoundCubit compoundCubit;
  late final AreaCubit areaCubit;

  @override
  void initState() {
    final GetIt getIt = GetIt.instance;
    compoundCubit = getIt<CompoundCubit>();
    areaCubit = getIt<AreaCubit>();

    compoundCubit.getAllCompounds();
    areaCubit.getAllAreas();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CompoundCubit, CompoundState>(
      bloc: compoundCubit,
      listener: (context, state) {
        if (state is CompundLoaded) {
          _options.addAll(state.compound
              .map(
                (e) => e.name,
              )
              .toList());
        }
  
      },
      builder: (context, state1) {
        
        return BlocConsumer<AreaCubit, AreaState>(
          bloc: areaCubit,
          listener: (context, state) {
            if (state is AreaLoaded) {
          _options.addAll(state.area
              .map(
                (e) => e.name,
              )
              .toList());
        }
          },
          builder: (context, state2) {
            if(state1 is CompundFailure){
              return const Text('error');
            }
            if(state1 is CompundLoaded && state2 is AreaLoaded) {
              return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Autocomplete<String>(
                optionsBuilder: (TextEditingValue textEditingValue) {
                  if (textEditingValue.text.isEmpty) {
                    return const Iterable<String>.empty();
                  }
                  return _options.where((String option) {
                    return option
                        .toLowerCase()
                        .contains(textEditingValue.text.toLowerCase());
                  });
                },
                onSelected: (String selection) {
                  debugPrint('You selected: $selection');
                },
                fieldViewBuilder: (context, textEditingController, focusNode,
                    onFieldSubmitted) {
                  return TextField(
                    controller: textEditingController,
                    focusNode: focusNode,
                    decoration: const InputDecoration(
                  hintText: 'Areas,Compound,Developer',
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black)),
                  disabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black)),
                  border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black)),
                  focusedBorder : OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black)),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Colors.blue,
                  )),
                  );
                },
              ),
            );
            }else{
              return const CircularProgressIndicator();
            }
          },
        );
      },
    );
  }

  
}
