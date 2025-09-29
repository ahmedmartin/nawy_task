import 'package:clean_architecture_posts_app/explre/domain/entities/area.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/compund.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/developer.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/property_type.dart';

class Apartment {
  int id;
  String slug;
  String name;
  PropertyType propertyType;
  Compound compound;
  Area area;
  Developer developer;
  String image;
  String finishing;
  int minUnitArea;
  int maxUnitArea;
  int minPrice;
  int maxPrice;
  String currency;
  int maxInstallmentYears;
  String maxInstallmentYearsMonths;
  int minInstallments;
  int minDownPayment;
  int numberOfBathrooms;
  int numberOfBedrooms;
  String minReadyBy;
  int sponsored;
  bool newProperty;
  bool resale;
  bool financing;
  String type;
  bool hasOffers;
  String ?offerTitle;
  bool limitedTimeOffer;
  int inQuickSearch;
  int completenessScore;
  bool favorite;
  String ?rankingType;
  int ?recommendedFinancing;
  double ?propertyRanking;
  int ?compoundRanking;

  Apartment(
      {required this.id,
      required this.slug,
      required this.name,
      required this.propertyType,
      required this.compound,
      required this.area,
      required this.developer,
      required this.image,
      required this.finishing,
      required this.minUnitArea,
      required this.maxUnitArea,
      required this.minPrice,
      required this.maxPrice,
      required this.currency,
      required this.maxInstallmentYears,
      required this.maxInstallmentYearsMonths,
      required this.minInstallments,
      required this.minDownPayment,
      required this.numberOfBathrooms,
      required this.numberOfBedrooms,
      required this.minReadyBy,
      required this.sponsored,
      required this.newProperty,
      required this.resale,
      required this.financing,
      required this.type,
      required this.hasOffers,
      required this.offerTitle,
      required this.limitedTimeOffer,
      required this.inQuickSearch,
      required this.completenessScore,
      required this.favorite,
      required this.rankingType,
      required this.recommendedFinancing,
      required this.propertyRanking,
      required this.compoundRanking,
      });

      Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['slug'] = slug;
    data['name'] = name;
    
    data['property_type'] = propertyType.toJson();
    
    
      data['compound'] = compound.toJson();
    
    
      data['area'] = area.toJson();
    
    
      data['developer'] = developer.toJson();
    
    data['image'] = image;
    data['finishing'] = finishing;
    data['min_unit_area'] = minUnitArea;
    data['max_unit_area'] = maxUnitArea;
    data['min_price'] = minPrice;
    data['max_price'] = maxPrice;
    data['currency'] = currency;
    data['max_installment_years'] = maxInstallmentYears;
    data['max_installment_years_months'] = maxInstallmentYearsMonths;
    data['min_installments'] = minInstallments;
    data['min_down_payment'] = minDownPayment;
    data['number_of_bathrooms'] = numberOfBathrooms;
    data['number_of_bedrooms'] = numberOfBedrooms;
    data['min_ready_by'] = minReadyBy;
    data['sponsored'] = sponsored;
    data['new_property'] = newProperty;
    data['resale'] = resale;
    data['financing'] = financing;
    data['type'] = type;
    data['has_offers'] = hasOffers;
    data['offer_title'] = offerTitle;
    data['limited_time_offer'] = limitedTimeOffer;
    data['in_quick_search'] = inQuickSearch;
    data['completeness_score'] = completenessScore;
    data['favorite'] = favorite;
    data['ranking_type'] = rankingType;
    data['recommended_financing'] = recommendedFinancing;
    data['property_ranking'] = propertyRanking;
    data['compound_ranking'] = compoundRanking;
    return data;
  }
}