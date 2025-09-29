import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';

class GetAllApartmentUseCase {

  final FavoriteRepo repository;

  GetAllApartmentUseCase(this.repository);

   List<Apartment> call()  {
    return  repository.getAllApartments();
  }

}