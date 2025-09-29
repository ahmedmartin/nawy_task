import 'package:bloc/bloc.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/filters.dart';
import 'package:clean_architecture_posts_app/explre/domain/usecases/get_all_filters_use_case.dart';
import 'package:equatable/equatable.dart';

part 'filter_state.dart';

class FilterCubit extends Cubit<FilterState> {
  final GetAllFiltersUseCase getAllFiltersUseCase;
  FilterCubit({required this.getAllFiltersUseCase}) : super(FilterInitial());

  Future<void>  getAllFilters() async {
    emit(FilterLoading());

    final result = await getAllFiltersUseCase.call();
    result.fold((l) => emit(FilterFailure(message: l.toString())), (r) => emit(FilterLoaded(filters: r)),);
  }
}
