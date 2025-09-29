part of 'apartment_local_storage_cubit.dart';

class ApartmentLocalStorageState extends Equatable {
  const ApartmentLocalStorageState();

  @override
  List<Object> get props => [];
}

class ApartmentLocalStorageInitial extends ApartmentLocalStorageState {}

class AddApartmentState extends ApartmentLocalStorageState{}

class DeleteApartmentState extends ApartmentLocalStorageState{}

class CheckApartmentState extends ApartmentLocalStorageState{
  final bool check;

  const CheckApartmentState({required this.check});
}

class GetAllApartmentState extends ApartmentLocalStorageState{
  final List<Apartment> apartments;

  const GetAllApartmentState({required this.apartments});
}

class GetApartmentState extends ApartmentLocalStorageState{
  final Apartment apartment;

  const GetApartmentState({required this.apartment});
}

