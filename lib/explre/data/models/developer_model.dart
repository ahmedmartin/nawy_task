
import 'package:clean_architecture_posts_app/explre/domain/entities/developer.dart';

class DeveloperModel extends Developer{

  DeveloperModel({id, name, slug, logoPath}) : super(id: id, name: name, slug:slug, logoPath: logoPath,);
  
  factory DeveloperModel.fromJson(Map<String, dynamic> json) {
    return DeveloperModel(
    id : json['id'],
    name : json['name'],
    slug : json['slug'],
    logoPath : json['logo_path'],
    );
  }

 
}