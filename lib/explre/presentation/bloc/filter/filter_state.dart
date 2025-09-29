part of 'filter_cubit.dart';

class FilterState extends Equatable {
  const FilterState();

  @override
  List<Object> get props => [];
}

class FilterInitial extends FilterState {}

class FilterLoading extends FilterState{}

class FilterLoaded extends FilterState{
  final Filters filters;

  const FilterLoaded({required this.filters});

  
}

class FilterFailure extends FilterState{
  final String message;

  const FilterFailure({required this.message});
}
