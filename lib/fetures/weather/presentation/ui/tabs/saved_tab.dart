import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_state.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/widgets/weather_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SavedTab extends StatelessWidget {
  const SavedTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          final savedWeather = state.saved;

          if (savedWeather.isEmpty) {
            return const Center(child: Text('No saved weather data.'));
          }

          return Column(
            children: savedWeather
                .map(
                  (weatherEntity) => WeatherCard(
                    weather: weatherEntity,
                    onSavedClick: () {
                      context.read<WeatherBloc>().add(
                        ChangeSavedWeatherEvent(weatherEntity),
                      );
                    },
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}
