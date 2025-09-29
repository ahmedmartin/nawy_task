import 'package:bloc/bloc.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/compund.dart';
import 'package:clean_architecture_posts_app/explre/domain/usecases/get_all_compounds_use_case.dart';
import 'package:equatable/equatable.dart';

part 'compound_state.dart';

class CompoundCubit extends Cubit<CompoundState> {
  final GetAllCompoundsUseCase getAllCompoundsUseCase;
  CompoundCubit({required this.getAllCompoundsUseCase}) : super(CompoundInitial());

  Future<void> getAllCompounds () async {
    emit(CompundLoading());

    final result = await getAllCompoundsUseCase.call();
    result.fold((l) => emit(CompundFailure(message: l.toString())), (r) => emit(CompundLoaded(compound: r)),);
  }
}
