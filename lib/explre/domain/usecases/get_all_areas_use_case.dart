

import 'package:clean_architecture_posts_app/explre/domain/entities/area.dart';
import 'package:clean_architecture_posts_app/explre/domain/repositories/explore_repository.dart';
import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

class GetAllAreasUseCase {
  final ExploreRepository repository;

  GetAllAreasUseCase(this.repository);

  Future<Either<Failure, List<Area>>> call() async {
    return await repository.getAllAreas();
  }
}