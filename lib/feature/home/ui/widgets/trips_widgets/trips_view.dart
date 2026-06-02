import 'package:faz/feature/home/ui/widgets/trips_widgets/custom_trip_item.dart';
import 'package:flutter/material.dart';

class TripsView extends StatelessWidget {
  const TripsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ListView.builder(itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: CustomTripItem(),
        );
      },itemCount: 10,shrinkWrap: true,physics: const NeverScrollableScrollPhysics(),),
    );
  }
}