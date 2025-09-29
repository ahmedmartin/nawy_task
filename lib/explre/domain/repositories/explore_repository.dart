

import 'package:clean_architecture_posts_app/explre/domain/entities/area.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/compund.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/filters.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/result.dart';
import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';

abstract class ExploreRepository {
  Future<Either<Failure, List<Area>>> getAllAreas();
  
  Future<Either<Failure, List<Compound>>> getAllCompounds();

  Future<Either<Failure, Filters>> getAllFilters();

  Future<Either<Failure, Result>> getAllResults();

}
