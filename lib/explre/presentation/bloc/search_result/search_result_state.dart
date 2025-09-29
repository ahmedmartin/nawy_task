part of 'search_result_cubit.dart';

class SearchResultState extends Equatable {
  const SearchResultState();

  @override
  List<Object> get props => [];
}

class SearchResultInitial extends SearchResultState {}

class SearchResultLoading extends SearchResultState{}

class SearchResultLoaded extends SearchResultState{
  final List<Apartment> apartments;

  const SearchResultLoaded({required this.apartments});
}

class SearchResultFailure extends SearchResultState{
  final String message;

  const SearchResultFailure({required this.message});
}
