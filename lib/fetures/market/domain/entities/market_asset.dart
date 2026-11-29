enum PriceDirection { up, down, none }

class MarketAsset {
  final String symbol;
  final String baseAsset;
  final String price;
  final String changePercentage24h;
  final double highPrice24h;
  final double lowPrice24h;
  final double volume24h;
  final PriceDirection lastDirection;

  const MarketAsset({
    required this.symbol,
    required this.baseAsset,
    required this.price,
    required this.changePercentage24h,
    required this.highPrice24h,
    required this.lowPrice24h,
    required this.volume24h,
    this.lastDirection = PriceDirection.none,
  });

  MarketAsset copyWith({
    String? symbol,
    String? baseAsset,
    String? price,
    String? changePercentage24h,
    double? highPrice24h,
    double? lowPrice24h,
    double? volume24h,
    PriceDirection? lastDirection,
  }) {
    return MarketAsset(
      symbol: symbol ?? this.symbol,
      baseAsset: baseAsset ?? this.baseAsset,
      price: price ?? this.price,
      changePercentage24h: changePercentage24h ?? this.changePercentage24h,
      highPrice24h: highPrice24h ?? this.highPrice24h,
      lowPrice24h: lowPrice24h ?? this.lowPrice24h,
      volume24h: volume24h ?? this.volume24h,
      lastDirection: lastDirection ?? this.lastDirection,
    );
  }

  @override
  List<Object?> get props => [
    symbol,
    price,
    baseAsset,
    changePercentage24h,
    highPrice24h,
    lowPrice24h,
    volume24h,
    lastDirection,
  ];
}
