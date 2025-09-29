
import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';

class GetApartmentUseCase {

  final FavoriteRepo repository;

  GetApartmentUseCase(this.repository);

   Apartment call(int apartmentId)  {
    return  repository.getApartment(apartmentId);
  }

}