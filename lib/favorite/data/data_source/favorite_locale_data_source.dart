import 'package:clean_architecture_posts_app/explre/data/models/apartment_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class FavoriteLocaleDataSource{
    createApartment(ApartmentModel apartment);

   ApartmentModel getApartment(int apartmentId);
   List<ApartmentModel> getAllApartments();

    deleteApartment(int apartmentId);

    bool checkApartmentAvailable(int apartmentId);
}

class FavoriteLocaleDataSourceImp extends FavoriteLocaleDataSource {

  final Box apartmentBox;

  FavoriteLocaleDataSourceImp({required this.apartmentBox});
    // Box which will use to store the things
    
    
    // Create or add single data in hive
    @override
      createApartment(ApartmentModel apartment) async {
        
       await apartmentBox.put(apartment.id, apartment.toJson());
        
    }
    
    // Create or add multiple data in hive
    // addAllApartment(List data) {
    //     apartmentBox.addAll(data);
    // }
    
    // Get All data  stored in hive
    @override
    List<ApartmentModel> getAllApartments() {
        final data =
        apartmentBox.keys.map((key) {
            
            return getApartment(key);
        }).toList();
        
        return data.reversed.toList();
    }
    
    // Get data for particular apartment in hive
    @override
      ApartmentModel getApartment(int key)  {
        final data =  apartmentBox.get(key);
        final object = castToStringDynamicMap(data);
       return ApartmentModel.fromJson(object);
    }
    
    Map<String, dynamic> castToStringDynamicMap(Map map) {
  return map.map((key, value){
    if(value is Map){
     value = castToStringDynamicMap(value);
    }
    return MapEntry(key.toString(), value);});
}
    // update data for particular apartment in hive
    // static updateApartment(int key, Map data) {
    //     apartmentBox.put(key, data);
    // }
    
    // delete data for particular apartment in hive
    @override
     deleteApartment(int key) {
        apartmentBox.delete(key);
    }
    
      @override
      bool checkApartmentAvailable(int apartmentId) {
        return apartmentBox.containsKey(apartmentId);
      }
    
    // delete data for particular apartment in hive
    // static deleteAllApartment(int key) {
    //     return apartmentBox.deleteAll(apartmentBox.keys);
    // }
}