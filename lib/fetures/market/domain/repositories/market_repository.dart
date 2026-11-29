import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/fetures/market/domain/entities/market_asset.dart';
import 'package:dartz/dartz.dart';

abstract class MarketRepository {
  Future<Either<Failure, List<MarketAsset>>> getInitialMarkets();

  Stream <Either<Failure , MarketAsset>> watchMarketTicks() ;
}
