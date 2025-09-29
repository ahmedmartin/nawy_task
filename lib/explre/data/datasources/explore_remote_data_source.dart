
import 'package:clean_architecture_posts_app/core/strings/api_urls.dart';
import 'package:clean_architecture_posts_app/explre/data/models/area_model.dart';
import 'package:clean_architecture_posts_app/explre/data/models/compund_model.dart';
import 'package:clean_architecture_posts_app/explre/data/models/filters_model.dart';
import 'package:clean_architecture_posts_app/explre/data/models/result_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

import '../../../core/error/exceptions.dart';

abstract class ExploreRemoteDataSource {
  Future<List<AreaModel>> getAllAreas();
  Future<List<CompoundModel>> getAllCompounds();
  Future<FiltersModel> getAllFilters();
  Future<ResultModel> getAllResults();
}

class ExploreRemoteDataSourceImpl implements ExploreRemoteDataSource {
  final Dio client;

  ExploreRemoteDataSourceImpl({required this.client});
  @override
  Future<List<AreaModel>> getAllAreas() async{
    final response = await client.get(AreasURL,);
    try{
    if (response.statusCode == 200) {
      return List<AreaModel>.from(response.data!.map((x) => AreaModel.fromJson(x)));
    } else {
      throw ServerException();
    }}catch(e){
      debugPrint(e.toString());
      throw ServerException();
    }
  }


  @override
  Future<List<CompoundModel>> getAllCompounds() async {
    try{
      final response = await client.get(CompoundsURL);
    if (response.statusCode == 200) {
      return List<CompoundModel>.from(response.data!.map((x) => CompoundModel.fromJson(x)));
    } else {
      throw ServerException();
    }
    }catch(e){
      debugPrint(e.toString());
      throw ServerException();
    }
  }

  @override
  Future<FiltersModel> getAllFilters() async {
    try{
      final response = await client.get(FiltersURL);
    if (response.statusCode == 200) {
      return FiltersModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
    }catch(e){
      debugPrint(e.toString());
      throw ServerException();
    }
  }

  @override
  Future<ResultModel> getAllResults() async {
    try{
      final response = await client.get(SearchURL);
    if (response.statusCode == 200) {
      return ResultModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
    }catch(e){
      debugPrint(e.toString());
      throw ServerException();
    }
  }

}
