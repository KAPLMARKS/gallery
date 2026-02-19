import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gallery/core/theme/app_colors.dart';
import 'package:gallery/home/domain/repositories/photo_repository.dart';
import 'package:gallery/home/presentation/photo_tab.dart';
import 'package:vector_graphics/vector_graphics.dart';

class HomeScreen extends StatelessWidget {
  final PhotoRepository repository;

  const HomeScreen({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                SearchBar(
                  leading: SvgPicture(
                    AssetBytesLoader('assets/svg/search.svg.vec'),
                    height: 16,
                    width: 16,
                    colorFilter: ColorFilter.mode(
                      AppColors.greySecondary,
                      BlendMode.srcIn,
                    ),
                  ),
                  hintText: 'Search',
                ),
                const SizedBox(height: 8),
                const TabBar(
                  tabs: [
                    Tab(text: 'New'),
                    Tab(text: 'Popular'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      PhotoTab(repository: repository, isNew: true),
                      PhotoTab(repository: repository, isPopular: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
