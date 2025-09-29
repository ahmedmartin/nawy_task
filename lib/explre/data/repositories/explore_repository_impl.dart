import 'package:clean_architecture_posts_app/explre/data/datasources/explore_remote_data_source.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/area.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/compund.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/filters.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/result.dart';
import 'package:clean_architecture_posts_app/explre/domain/repositories/explore_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/network/network_info.dart';

class ExploreRepositoryImpl implements ExploreRepository {
  final ExploreRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ExploreRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });



  @override
  Future<Either<Failure, List<Area>>> getAllAreas() async {
    try {
      return Right(await remoteDataSource.getAllAreas());
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
   Future<Either<Failure, List<Compound>>> getAllCompounds() async {
    try {
      return Right(await remoteDataSource.getAllCompounds());
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
   Future<Either<Failure, Filters>> getAllFilters() async {
    try {
      return Right(await remoteDataSource.getAllFilters());
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
   Future<Either<Failure, Result>> getAllResults() async {
    try {
      return Right(await remoteDataSource.getAllResults());
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
