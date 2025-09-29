import 'package:bloc/bloc.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';
import 'package:clean_architecture_posts_app/explre/domain/usecases/get_search_result_use_case.dart';
import 'package:equatable/equatable.dart';

part 'search_result_state.dart';

class SearchResultCubit extends Cubit<SearchResultState> {
  final GetSearchResultUseCase getSearchResultUseCase;
  SearchResultCubit({required this.getSearchResultUseCase}) : super(SearchResultInitial());

  Future<void> getSearchResult () async {
    emit(SearchResultLoading());

    final result = await getSearchResultUseCase.call();
    result.fold((l) => emit(SearchResultFailure(message: l.toString())), (r) => emit(SearchResultLoaded(apartments: r.apartments)),);
  }
}
