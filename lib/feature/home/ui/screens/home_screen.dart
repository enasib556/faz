import 'package:faz/feature/home/ui/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import '../widgets/apartments_view/apartments_view.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/home_tabs.dart';
import '../widgets/hotels_view/hotels_view.dart';
import '../widgets/trips_widgets/trips_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 25),
          child: Column(
            children: [
                CustomAppBar(),
                const SizedBox(height: 16),
                CustomSearchBar(),
                const SizedBox(height: 16),
                HomeTabs(),
              Expanded(
                child: TabBarView(
                  children: [
                    TripsView(),
                    ApartmentsView(),
                    HotelsView(),
                  ],
                ),
              ),
          ]
                    ),
      )
      ),
      ),
    );
  }
}
