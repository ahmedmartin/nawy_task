import 'package:clean_architecture_posts_app/explre/domain/entities/area.dart';

class AreaModel extends Area {
 
  AreaModel({id, name,}) : super(id: id, name: name,);

  factory AreaModel.fromJson(Map<String, dynamic> json) {
   return AreaModel( id : json['id'],
    name : json['name'],
   );
  }

  
}

