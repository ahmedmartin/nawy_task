
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';

class CheckApartmentUseCase {

  final FavoriteRepo repository;

  CheckApartmentUseCase(this.repository);

   call(int apartmentId) {
    return repository.checkApartmentAvailable(apartmentId);
  }

}