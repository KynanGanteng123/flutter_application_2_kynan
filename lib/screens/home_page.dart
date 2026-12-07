import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';
import '../widgets/course_card.dart';
import 'course_detail_page.dart';
import 'courses_page.dart';
import 'favorites_page.dart';

const String studentName = 'Komang Kynan Tristan Amandio';
const String studentId = '2415051040';
const String apiUrl = 'https://jsonplaceholder.typicode.com/posts';

// Fungsi sementara HTTP GET pada Tahap 2 (akan dipindah ke service pada Tahap 4)
Future<List<dynamic>> fetchCoursesFromApi() async {
  final response = await http.get(Uri.parse(apiUrl));
  debugPrint('HTTP Status Code: ${response.statusCode}');
  if (response.statusCode == 200) {
    final list = jsonDecode(response.body) as List<dynamic>;
    debugPrint('Jumlah item API: ${list.length}');
    return list;
  }
  throw Exception('HTTP ${response.statusCode}');
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  late Future<List<dynamic>> _apiPostsFuture;

  @override
  void initState() {
    super.initState();
    _apiPostsFuture = fetchCoursesFromApi();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;
        final pages = [
          _buildHomeTab(context, provider),
          const CoursesPage(),
          const FavoritesPage(),
        ];

        return Scaffold(
          backgroundColor: Colors.grey[100],
          appBar: AppBar(
            title: const Text(
              'Course Data Manager - Tahap 2',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            backgroundColor: Colors.indigo,
            centerTitle: true,
          ),
          body: SafeArea(
            child: Row(
              children: [
                if (isWide)
                  NavigationRail(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
                    labelType: NavigationRailLabelType.all,
                    destinations: const [
                      NavigationRailDestination(icon: Icon(Icons.home), label: Text('Home')),
                      NavigationRailDestination(icon: Icon(Icons.menu_book), label: Text('Courses')),
                      NavigationRailDestination(icon: Icon(Icons.favorite), label: Text('Favorites')),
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
                    const NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
                    const NavigationDestination(icon: Icon(Icons.menu_book), label: 'Courses'),
                    NavigationDestination(
                      icon: Badge(label: Text('${provider.favoriteCount}'), child: const Icon(Icons.favorite)),
                      label: 'Favorites',
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _buildHomeTab(BuildContext context, CourseProvider provider) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: const Padding(
              padding: EdgeInsets.all(14.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.indigo,
                    backgroundImage: AssetImage('assets/images/profile.jpg'),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '$studentId • $studentName',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          FutureBuilder<List<dynamic>>(
            future: _apiPostsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(14),
                    child: Row(
                      children: [
                        SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                        SizedBox(width: 12),
                        Text('Mengambil data HTTP GET...'),
                      ],
                    ),
                  ),
                );
              }
              if (snapshot.hasError) {
                return Card(
                  color: Colors.red.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text('Error HTTP GET: ${snapshot.error}', style: const TextStyle(color: Colors.red)),
                  ),
                );
              }
              final posts = snapshot.data!;
              return Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green.shade200),
                      ),
                      child: Text(
                        'HTTP GET 200 OK • Jumlah item dari REST API: ${posts.length}',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 13),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: ListView.builder(
                        itemCount: posts.length > 5 ? 5 : posts.length,
                        itemBuilder: (context, index) {
                          final item = posts[index] as Map<String, dynamic>;
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              leading: CircleAvatar(child: Text('${item['id']}')),
                              title: Text(
                                '${item['title']}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                              subtitle: Text('Kode: API-${item['id']} • userId: ${item['userId']}'),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
