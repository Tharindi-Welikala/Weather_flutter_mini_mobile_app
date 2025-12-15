import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class WeatherIcon extends StatelessWidget {
  final String iconCode;
  final double size;

  const WeatherIcon({super.key, required this.iconCode, this.size = 100});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: "https://openweathermap.org/img/wn/$iconCode@4x.png",
      placeholder: (_, _) => SpinKitWave(color: Colors.blue, size: size * 0.5),
      errorWidget: (_, _, _) => Icon(Icons.cloud_off, size: size, color: Colors.grey),
      width: size,
      height: size,
    );
  }
}