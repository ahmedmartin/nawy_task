class Filters {
  List<String> finishings;
  int minBedrooms;
  int maxBedrooms;
  int minBathrooms;
  int maxBathrooms;
  int minUnitArea;
  int maxUnitArea;
  int minPrice;
  int maxPrice;
  List<int> priceList;
  List<int> minPriceList;
  List<int> maxPriceList;
  int minInstallmentYears;
  int maxInstallmentYears;
  List<int> installmentYearsList;
  int minDownPayment;
  int maxDownPayment;
  List<int> downPaymentList;
  int minInstallments;
  int maxInstallments;
  List<int> installmentsList;
  String maxReadyBy;
  List<String> saleTypes;

  Filters(
      {required this.finishings,
      required this.minBedrooms,
      required this.maxBedrooms,
      required this.minBathrooms,
      required this.maxBathrooms,
      required this.minUnitArea,
      required this.maxUnitArea,
      required this.minPrice,
      required this.maxPrice,
      required this.priceList,
      required this.minPriceList,
      required this.maxPriceList,
      required this.minInstallmentYears,
      required this.maxInstallmentYears,
      required this.installmentYearsList,
      required this.minDownPayment,
      required this.maxDownPayment,
      required this.downPaymentList,
      required this.minInstallments,
      required this.maxInstallments,
      required this.installmentsList,
      required this.maxReadyBy,
      required this.saleTypes});

}


