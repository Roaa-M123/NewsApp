import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/helpers/l10n_extensions.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../../core/service_locator/service_locator.dart';
import '../../../core/utils/breakpoints.dart';
import '../../../domain/entity/news_entity/news_category.dart';
import '../../controllers/favorites_cubit/favorites_cubit.dart';
import '../../controllers/news_cubit/news_cubit.dart';
import 'category_screen.dart';
import 'fav_screen.dart';


class NewsAppLayoutScreen extends StatefulWidget {
  const NewsAppLayoutScreen({super.key});

  @override
  State<NewsAppLayoutScreen> createState() => _NewsAppLayoutScreenState();
}

class _NewsAppLayoutScreenState extends State<NewsAppLayoutScreen> {
  static const _tabIcons = [Icons.public, Icons.business_center, Icons.memory];

  int _currentIndex = 0;

  late final List<NewsCubit> _newsCubits;

  @override
  void initState() {
    super.initState();
    context.read<FavoritesCubit>().load();
    _newsCubits = [
      for (final category in NewsCategory.values)
        getIt<NewsCubit>(param1: category)..loadFirstPage(),
    ];
  }

  @override
  void dispose() {
    for (final cubit in _newsCubits) {
      cubit.close();
    }
    super.dispose();
  }

  void _onTabTapped(int index) {
    // _newsCubits[index].loadFirstPage();
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final categories = NewsCategory.values;

    final labels = [
      for (final category in categories) category.localizedTab(l10n),
      l10n.tabFavorites,
    ];
    final icons = [..._tabIcons, Icons.favorite];


    final pages = IndexedStack(
      index: _currentIndex,
      children: [
        for (final (index, category) in categories.indexed)
          HeroMode(
            enabled: _currentIndex == index,
            child: BlocProvider.value(
              value: _newsCubits[index],
              child: NewsCategoryScreen(category: category),
            ),
          ),
        HeroMode(
          enabled: _currentIndex == categories.length,
          child: const FavoritesScreen(),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= Breakpoints.rail) {
          return Scaffold(
            body: Row(
              children: [
                SafeArea(
                  child: NavigationRail(
                    selectedIndex: _currentIndex,
                    onDestinationSelected: _onTabTapped,
                    labelType: NavigationRailLabelType.all,
                    destinations: [
                      for (final (index, label) in labels.indexed)
                        NavigationRailDestination(
                          icon: Icon(icons[index]),
                          label: Text(label),
                        ),
                    ],
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: pages),
              ],
            ),
          );
        }

        return Scaffold(
          body: pages,
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: _onTabTapped,
            items: [
              for (final (index, label) in labels.indexed)
                BottomNavigationBarItem(icon: Icon(icons[index]), label: label),
            ],
          ),
        );
      },
    );
  }
}
