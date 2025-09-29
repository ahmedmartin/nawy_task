import 'package:clean_architecture_posts_app/explre/data/models/area_model.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/compund.dart';

class CompoundModel extends Compound{
  

  CompoundModel(
      {
        id,
      areaId,
      developerId,
      name,
      slug,
      updatedAt,
      imagePath,
      nawyOrganizationId,
      hasOffers,
      area,
      lat,
      long,
      }) : super(
        id: id, 
      areaId: areaId, 
      developerId: developerId,
       name: name, 
      slug: slug, 
      updatedAt: updatedAt, 
      imagePath: imagePath, 
      nawyOrganizationId: nawyOrganizationId, 
      hasOffers: hasOffers, 
      area: area,
      lat: lat,
      long: long,
      );

  factory CompoundModel.fromJson(Map<String, dynamic> json) {
    return CompoundModel(
    id : json['id'],
    areaId : json['area_id'],
    developerId : json['developer_id'],
    name : json['name'],
    slug : json['slug'],
    updatedAt : json['updated_at'],
    imagePath : json['image_path'],
    nawyOrganizationId : json['nawy_organization_id'],
    hasOffers : json['has_offers'],
    area : json['area'] != null?  AreaModel.fromJson(json['area']):null,
    lat: json['lat'],
    long: json['long'],
    );
  }

  
}

