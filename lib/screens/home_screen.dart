import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/image_slider.dart';
import '../widgets/category_grid.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/floating_action_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          const CustomAppBar(),
          const SliverToBoxAdapter(child: ImageSlider()),
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: CategoryGrid(),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
      floatingActionButton: const CustomFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
