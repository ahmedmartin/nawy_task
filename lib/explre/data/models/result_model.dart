import 'package:clean_architecture_posts_app/explre/data/models/apartment_model.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/result.dart';

class ResultModel extends Result {
  ResultModel({
    totalCompounds,
    totalProperties,
    totalPropertyGroups,
    apartments,
  }) : super(
            totalCompounds: totalCompounds,
            totalProperties: totalProperties,
            totalPropertyGroups: totalPropertyGroups,
            apartments: apartments);

  factory ResultModel.fromJson(Map<String, dynamic> json) {
    List<Apartment> apartmentsList = [];
    if (json['values'] != null) {
      json['values'].forEach((v) {
        apartmentsList.add(ApartmentModel.fromJson(v));
      });
    }
    return ResultModel(
      totalCompounds: json['total_compounds'],
      totalProperties: json['total_properties'],
      totalPropertyGroups: json['total_property_groups'],
      apartments: apartmentsList,
    );
  }
}
