import 'package:clean_architecture_posts_app/explre/domain/entities/result.dart';
import 'package:clean_architecture_posts_app/explre/domain/repositories/explore_repository.dart';
import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

class GetSearchResultUseCase {
  final ExploreRepository repository;

  GetSearchResultUseCase(this.repository);

  Future<Either<Failure, Result>> call() async {
    return await repository.getAllResults();
  }
}