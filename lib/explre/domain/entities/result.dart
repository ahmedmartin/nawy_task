import 'package:clean_architecture_posts_app/explre/domain/entities/apartment.dart';

class Result {
  int totalCompounds;
  int totalProperties;
  int totalPropertyGroups;
  List<Apartment> apartments;

  Result(
      {required this.totalCompounds,
      required this.totalProperties,
      required this.totalPropertyGroups,
      required this.apartments,
      });

}



