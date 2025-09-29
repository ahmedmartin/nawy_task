part of 'area_cubit.dart';

 class AreaState extends Equatable {
  const AreaState();

  @override
  List<Object> get props => [];
}

class AreaInitial extends AreaState {}

class AreaLoading extends AreaState{}

class AreaLoaded extends AreaState{
  final List<Area> area;

  const AreaLoaded({required this.area});

  
}

class AreaFailure extends AreaState{
  final String message;

  const AreaFailure({required this.message});
}
