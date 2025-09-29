import 'package:clean_architecture_posts_app/explre/domain/entities/filters.dart';

class FiltersModel extends Filters{


  FiltersModel(
      {finishings,
      minBedrooms,
      maxBedrooms,
      minBathrooms,
      maxBathrooms,
      minUnitArea,
      maxUnitArea,
      minPrice,
      maxPrice,
      priceList,
      minPriceList,
      maxPriceList,
      minInstallmentYears,
      maxInstallmentYears,
      installmentYearsList,
      minDownPayment,
      maxDownPayment,
      downPaymentList,
      minInstallments,
      maxInstallments,
      installmentsList,
      maxReadyBy,
      amenities,
      tags,
      propertyTypes,
      sortings,
      saleTypes}) : super(finishings: finishings, minBedrooms: minBedrooms, maxBedrooms: maxBedrooms, minBathrooms: minBathrooms, maxBathrooms: maxBathrooms, minUnitArea: minUnitArea, maxUnitArea: maxUnitArea, minPrice: minPrice, maxPrice: maxPrice, priceList: priceList, minPriceList: minPriceList, maxPriceList: maxPriceList, minInstallmentYears: minInstallmentYears, maxInstallmentYears: maxInstallmentYears, installmentYearsList: installmentYearsList, minDownPayment: minDownPayment, maxDownPayment: maxDownPayment, downPaymentList: downPaymentList, minInstallments: minInstallments, maxInstallments: maxInstallments, installmentsList: installmentsList, maxReadyBy: maxReadyBy, saleTypes: saleTypes,);

  factory FiltersModel.fromJson(Map<String, dynamic> json) {
    return FiltersModel(
    finishings : json['finishings'].cast<String>(),
    minBedrooms : json['min_bedrooms'],
    maxBedrooms : json['max_bedrooms'],
    minBathrooms : json['min_bathrooms'],
    maxBathrooms : json['max_bathrooms'],
    minUnitArea : json['min_unit_area'],
    maxUnitArea : json['max_unit_area'],
    minPrice : json['min_price'],
    maxPrice : json['max_price'],
    priceList : json['price_list'].cast<int>(),
    minPriceList : json['min_price_list'].cast<int>(),
    maxPriceList : json['max_price_list'].cast<int>(),
    minInstallmentYears : json['min_installment_years'],
    maxInstallmentYears : json['max_installment_years'],
    installmentYearsList : json['installment_years_list'].cast<int>(),
    minDownPayment : json['min_down_payment'],
    maxDownPayment : json['max_down_payment'],
    downPaymentList : json['down_payment_list'].cast<int>(),
    minInstallments : json['min_installments'],
    maxInstallments : json['max_installments'],
    installmentsList : json['installments_list'].cast<int>(),
    maxReadyBy : json['max_ready_by'],
    saleTypes: json['sale_types'].cast<String>(),
    );
  }
}


