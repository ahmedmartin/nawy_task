
import 'package:clean_architecture_posts_app/explre/domain/entities/area.dart';

class Compound {
  int id;
  int ?areaId;
  int ?developerId;
  String name;
  String slug;
  String ?updatedAt;
  String? imagePath;
  int ?nawyOrganizationId;
  bool ?hasOffers;
  Area ?area;
  double ?lat;
  double ?long;

  Compound(
      {
        required this.id,
      required this.areaId,
      required this.developerId,
      required this.name,
      required this.slug,
      required this.updatedAt,
      required this.imagePath,
      required this.nawyOrganizationId,
      required this.hasOffers,
      required this.area,
      required this.long,
      required this.lat
      });

      Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = this.id;
    data['lat'] = this.lat;
    data['long'] = this.long;
    data['name'] = this.name;
    data['slug'] = this.slug;
    data['nawy_organization_id'] = this.nawyOrganizationId;
    return data;
  }
}