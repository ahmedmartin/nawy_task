import 'package:clean_architecture_posts_app/explre/domain/entities/property_type.dart';

class PropertyTypeModel extends PropertyType{

  PropertyTypeModel({id, manualRanking,name}) : super(id: id, name: name, manualRanking: manualRanking);

  factory PropertyTypeModel.fromJson(Map<String, dynamic> json) {
    return PropertyTypeModel(
    id : json['id'],
    name : json['name'],
    manualRanking: json['manual_ranking'],);
  }

 

}