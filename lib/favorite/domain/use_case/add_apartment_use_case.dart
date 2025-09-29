

import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';

class AddApartmentUseCase {

  final FavoriteRepo repository;

  AddApartmentUseCase(this.repository);

   call(Apartment apartment) {
    return  repository.createApartment(apartment);
  }

}