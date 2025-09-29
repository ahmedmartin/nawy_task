
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';

class DeleteApartmentUseCase {

  final FavoriteRepo repository;

  DeleteApartmentUseCase(this.repository);

   call(int apartmentId) {
    return  repository.deleteApartment(apartmentId);
  }

}