
import 'package:clean_architecture_posts_app/explre/domain/entities/compund.dart';
import 'package:clean_architecture_posts_app/explre/domain/repositories/explore_repository.dart';
import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

class GetAllCompoundsUseCase {
  final ExploreRepository repository;

  GetAllCompoundsUseCase(this.repository);

  Future<Either<Failure, List<Compound>>> call() async {
    return await repository.getAllCompounds();
  }
}