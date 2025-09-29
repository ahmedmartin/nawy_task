

import 'package:clean_architecture_posts_app/explre/data/models/apartment_model.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';
import 'package:clean_architecture_posts_app/favorite/data/data_source/favorite_locale_data_source.dart';
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';

class FavoriteRepoImpl extends FavoriteRepo{
  final FavoriteLocaleDataSource favoriteLocaleDataSource;

  FavoriteRepoImpl({required this.favoriteLocaleDataSource});

  @override
  bool checkApartmentAvailable(int apartmentId) {
    return favoriteLocaleDataSource.checkApartmentAvailable(apartmentId);
  }

  @override
  createApartment(Apartment apartment) {
    ApartmentModel model = ApartmentModel.fromJson(apartment.toJson());
    return favoriteLocaleDataSource.createApartment(model);
  }

  @override
  deleteApartment(int apartmentId) {
    return favoriteLocaleDataSource.deleteApartment(apartmentId);
  }

  @override
  Apartment getApartment(int apartmentId)  {
    return  favoriteLocaleDataSource.getApartment(apartmentId);
  }
  
  @override
  List<Apartment> getAllApartments() {
    return favoriteLocaleDataSource.getAllApartments();
  }

 
}