import 'package:coin_live_tracker/fetures/weather/presentation/ui/widgets/weather_card.dart';
import 'package:flutter/material.dart';

class WeatherAnimation extends StatefulWidget {
  final WeatherCondition condition;

  const WeatherAnimation({super.key, required this.condition});

  @override
  State<WeatherAnimation> createState() => _WeatherAnimationState();
}

class _WeatherAnimationState extends State<WeatherAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    switch (widget.condition) {
      case WeatherCondition.sunny:
        return _sunnyAnimation();

      case WeatherCondition.cloudy:
        return _cloudyAnimation();

      case WeatherCondition.rainy:
        return _rainyAnimation();
    }
  }

  Widget _sunnyAnimation() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _controller.value * 0.35,
          child: Transform.scale(
            scale: 0.9 + (_controller.value * 0.12),
            child: child,
          ),
        );
      },
      child: const Icon(
        Icons.wb_sunny_rounded,
        color: Color(0xFFFFD166),
        size: 65,
      ),
    );
  }

  Widget _cloudyAnimation() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset((_controller.value - 0.5) * 14, 0),
          child: child,
        );
      },
      child: const Icon(Icons.cloud_rounded, color: Colors.white, size: 70),
    );
  }

  Widget _rainyAnimation() {
    return SizedBox(
      width: 85,
      height: 85,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              const Positioned(
                top: 0,
                child: Icon(Icons.cloud_rounded, color: Colors.white, size: 58),
              ),
              for (int i = 0; i < 3; i++)
                Positioned(
                  top: 43 + ((_controller.value + i / 3) % 1) * 32,
                  left: 22.0 + (i * 17),
                  child: const Icon(
                    Icons.water_drop_rounded,
                    color: Color(0xFF8DD8FF),
                    size: 12,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
