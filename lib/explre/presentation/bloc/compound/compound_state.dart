part of 'compound_cubit.dart';

class CompoundState extends Equatable {
  const CompoundState();

  @override
  List<Object> get props => [];
}

class CompoundInitial extends CompoundState {}

class CompundLoading extends CompoundState{}

class CompundLoaded extends CompoundState{
  final List<Compound> compound;

  const CompundLoaded({required this.compound});

  
}

class CompundFailure extends CompoundState{
  final String message;

  const CompundFailure({required this.message});
}
