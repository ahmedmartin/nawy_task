import 'package:clean_architecture_posts_app/explre/domain/entities/filters.dart';
import 'package:clean_architecture_posts_app/explre/domain/repositories/explore_repository.dart';
import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

class GetAllFiltersUseCase {
  final ExploreRepository repository;

  GetAllFiltersUseCase(this.repository);

  Future<Either<Failure, Filters>> call() async {
    return await repository.getAllFilters();
  }
}