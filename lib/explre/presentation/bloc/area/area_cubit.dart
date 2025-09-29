import 'package:bloc/bloc.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/area.dart';
import 'package:clean_architecture_posts_app/explre/domain/usecases/get_all_areas_use_case.dart';
import 'package:equatable/equatable.dart';

part 'area_state.dart';

class AreaCubit extends Cubit<AreaState> {
  final GetAllAreasUseCase allAreasUseCase;
  AreaCubit({required this.allAreasUseCase}) : super(AreaInitial());

  void getAllAreas() async {
    emit(AreaLoading());

    final result = await allAreasUseCase.call();
    result.fold((l) => emit(AreaFailure(message: l.toString())), (r) => emit(AreaLoaded(area: r)),);
  }
}
