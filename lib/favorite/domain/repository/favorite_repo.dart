
import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';

abstract class FavoriteRepo{
    createApartment(Apartment apartment);

    Apartment getApartment(int apartmentId);
    List<Apartment> getAllApartments();

    deleteApartment(int apartmentId);

    bool checkApartmentAvailable(int apartmentId);
}