
import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/core/usecase/use_case.dart';
import 'package:coin_live_tracker/fetures/market/domain/entities/market_asset.dart';
import 'package:coin_live_tracker/fetures/market/domain/repositories/market_repository.dart';
import 'package:dartz/dartz.dart';

class WatchMarketTicks implements StreamUseCase<MarketAsset, NoParams> {
  const WatchMarketTicks(this._repository);

  final MarketRepository _repository;

  @override
  Stream<Either<Failure, MarketAsset>> call(NoParams params) {
    return _repository.watchMarketTicks();
  }
}