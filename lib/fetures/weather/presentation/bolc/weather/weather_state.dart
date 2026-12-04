import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';
import 'package:equatable/equatable.dart';

enum WeatherStatus { initial, loading, loaded, error }

enum ConnectionStatus { connecting, live, reconnecting, disconnected }

class WeatherState extends Equatable {
  const WeatherState({
    this.selectedIndex = 0,
    this.status = WeatherStatus.initial,
    this.connectionStatus = ConnectionStatus.disconnected,
    this.assets = const [],
    this.saved = const [],
    this.singleObject,
    this.searchQuery = '',
    this.errorMessage,
  });
  final int selectedIndex;
  final WeatherStatus status;
  final ConnectionStatus connectionStatus;
  final List<CurrentWeatherEntity> saved;
  final List<CurrentWeatherEntity> assets;
  final CurrentWeatherEntity? singleObject;
  final String searchQuery;
  final String? errorMessage;

  WeatherState copyWith({
    int? selectedIndex,
    WeatherStatus? status,
    ConnectionStatus? connectionStatus,
    List<CurrentWeatherEntity>? saved,
    List<CurrentWeatherEntity>? assets,
    CurrentWeatherEntity? singleObject,
    String? searchQuery,
    String? errorMessage,
    bool clearError = false,
  }) {
    return WeatherState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      status: status ?? this.status,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      assets: assets ?? this.assets,
      saved: saved ?? this.saved,
      singleObject: singleObject ?? this.singleObject,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  List<CurrentWeatherEntity> get filteredAssets {
    if (searchQuery.isEmpty) {
      return assets;
    } else {
      return assets
          .where(
            (asset) =>
                asset.cityName?.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ??
                false,
          )
          .toList();
    }
  }

  @override
  List<Object?> get props => [
    status,
    connectionStatus,
    saved,
    assets,
    singleObject,
    searchQuery,
    errorMessage,
    selectedIndex,
  ];
}
