import 'package:clean_architecture_posts_app/explre/data/models/area_model.dart';
import 'package:clean_architecture_posts_app/explre/data/models/compund_model.dart';
import 'package:clean_architecture_posts_app/explre/data/models/developer_model.dart';
import 'package:clean_architecture_posts_app/explre/data/models/property_type_model.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';

class ApartmentModel extends Apartment {
  ApartmentModel({
    required super.id,
    required super.slug,
    required super.name,
    required super.propertyType,
    required super.compound,
    required super.area,
    required super.developer,
    required super.image,
    required super.finishing,
    required super.minUnitArea,
    required super.maxUnitArea,
    required super.minPrice,
    required super.maxPrice,
    required super.currency,
    required super.maxInstallmentYears,
    required super.maxInstallmentYearsMonths,
    required super.minInstallments,
    required super.minDownPayment,
    required super.numberOfBathrooms,
    required super.numberOfBedrooms,
    required super.minReadyBy,
    required super.sponsored,
    required super.newProperty,
    required super.resale,
    required super.financing,
    required super.type,
    required super.hasOffers,
    required super.offerTitle,
    required super.limitedTimeOffer,
    required super.inQuickSearch,
    required super.completenessScore,
    required super.favorite,
    required super.rankingType,
    required super.recommendedFinancing,
    required super.propertyRanking,
    required super.compoundRanking,
  });

  factory ApartmentModel.fromJson(Map<String, dynamic> json) {
    return ApartmentModel(
      id: json['id'],
      slug: json['slug'],
      name: json['name'],
      propertyType: PropertyTypeModel.fromJson(json['property_type']),
      compound: CompoundModel.fromJson(json['compound']),
      area: AreaModel.fromJson(json['area']),
      developer: DeveloperModel.fromJson(json['developer']),
      image: json['image'],
      finishing: json['finishing'],
      minUnitArea: json['min_unit_area'],
      maxUnitArea: json['max_unit_area'],
      minPrice: json['min_price'],
      maxPrice: json['max_price'],
      currency: json['currency'],
      maxInstallmentYears: json['max_installment_years'],
      maxInstallmentYearsMonths: json['max_installment_years_months'],
      minInstallments: json['min_installments'],
      minDownPayment: json['min_down_payment'],
      numberOfBathrooms: json['number_of_bathrooms'],
      numberOfBedrooms: json['number_of_bedrooms'],
      minReadyBy: json['min_ready_by'],
      sponsored: json['sponsored'],
      newProperty: json['new_property'],
      resale: json['resale'],
      financing: json['financing'],
      type: json['type'],
      hasOffers: json['has_offers'],
      offerTitle: json['offer_title'],
      limitedTimeOffer: json['limited_time_offer'],
      inQuickSearch: json['in_quick_search'],
      completenessScore: json['completeness_score'],
      favorite: json['favorite'],
      rankingType: json['ranking_type'],
      recommendedFinancing: json['recommended_financing'],
      propertyRanking: json['property_ranking'],
      compoundRanking: json['compound_ranking'],
    );
  }

   
}
