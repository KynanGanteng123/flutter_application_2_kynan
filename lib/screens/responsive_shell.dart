import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';
import 'course_list_page.dart';
import 'favorites_page.dart';

class ResponsiveShell extends StatefulWidget {
  const ResponsiveShell({super.key});

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;
        const pages = [
          CourseListPage(showFilter: false),
          CourseListPage(showFilter: true),
          FavoritesPage(),
        ];

        return Scaffold(
          backgroundColor: Colors.grey[100],
          appBar: AppBar(
            title: const Text(
              'Course Data Manager',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            backgroundColor: Colors.indigo,
            centerTitle: true,
            actions: [
              IconButton(
                tooltip: 'Refresh Data',
                icon: const Icon(Icons.refresh, color: Colors.white),
                onPressed: () => context.read<CourseProvider>().loadCourses(),
              ),
              IconButton(
                tooltip: 'Simulasi Error',
                icon: const Icon(Icons.bug_report_outlined, color: Colors.white),
                onPressed: () =>
                    context.read<CourseProvider>().loadCourses(simulateError: true),
              ),
            ],
          ),
          body: SafeArea(
            child: Row(
              children: [
                if (isWide)
                  NavigationRail(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
                    labelType: NavigationRailLabelType.all,
                    destinations: [
                      const NavigationRailDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: Text('Home'),
                      ),
                      const NavigationRailDestination(
                        icon: Icon(Icons.menu_book_outlined),
                        selectedIcon: Icon(Icons.menu_book),
                        label: Text('Courses'),
                      ),
                      NavigationRailDestination(
                        icon: Badge(
                          label: Text('${provider.favoriteCount}'),
                          child: const Icon(Icons.favorite_outline),
                        ),
                        selectedIcon: Badge(
                          label: Text('${provider.favoriteCount}'),
                          child: const Icon(Icons.favorite, color: Colors.red),
                        ),
                        label: const Text('Favorites'),
                      ),
                    ],
                  ),
                Expanded(child: pages[_selectedIndex]),
              ],
            ),
          ),
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
                  destinations: [
                    const NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    const NavigationDestination(
                      icon: Icon(Icons.menu_book_outlined),
                      selectedIcon: Icon(Icons.menu_book),
                      label: 'Courses',
                    ),
                    NavigationDestination(
                      icon: Badge(
                        label: Text('${provider.favoriteCount}'),
                        child: const Icon(Icons.favorite_outline),
                      ),
                      selectedIcon: Badge(
                        label: Text('${provider.favoriteCount}'),
                        child: const Icon(Icons.favorite, color: Colors.red),
                      ),
                      label: 'Favorites',
                    ),
                  ],
                ),
        );
      },
    );
  }
}
