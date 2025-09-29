import 'package:bloc/bloc.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/add_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/check_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/delete_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/get_all_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/get_apartment_use_case.dart';
import 'package:equatable/equatable.dart';

part 'apartment_local_storage_state.dart';

class ApartmentLocalStorageCubit extends Cubit<ApartmentLocalStorageState> {

  final GetAllApartmentUseCase getAllApartmentUseCase;
  final GetApartmentUseCase getApartmentUseCase;
  final CheckApartmentUseCase checkApartmentUseCase;
  final DeleteApartmentUseCase deleteApartmentUseCase;
  final AddApartmentUseCase addApartmentUseCase;
  ApartmentLocalStorageCubit({required this.getAllApartmentUseCase,required this.getApartmentUseCase,required this.checkApartmentUseCase,required this.deleteApartmentUseCase,required this.addApartmentUseCase}) : super(ApartmentLocalStorageInitial());


   getAllApartment(){
    emit(ApartmentLocalStorageInitial());
    emit(GetAllApartmentState(apartments: getAllApartmentUseCase.call()));
    
  }

   getApartment(int apartmentId){
    emit(ApartmentLocalStorageInitial());
    emit(GetApartmentState(apartment: getApartmentUseCase.call(apartmentId))) ;
  }

  deleteApartment(int apartmentId){
    emit(ApartmentLocalStorageInitial());
    deleteApartmentUseCase.call(apartmentId);
    emit(DeleteApartmentState());
  }

  checkApartment(int apartmentId){
    emit(ApartmentLocalStorageInitial());
    emit(CheckApartmentState(check: checkApartmentUseCase.call(apartmentId))) ;
  }

  addApartment(Apartment apartment){
    emit(ApartmentLocalStorageInitial());
    addApartmentUseCase.call(apartment);
    emit(AddApartmentState());
  }
}
