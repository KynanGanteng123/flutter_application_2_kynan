import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

const String studentName = 'Komang Kynan Tristan Amandio';
const String studentId = '2415051040';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course Explorer - Tahap 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const DashboardPage(),
    );
  }
}

Future<Map<String, dynamic>> loadStudentData() async {
  final jsonString = await rootBundle.loadString('assets/data/student_data.json');
  return jsonDecode(jsonString) as Map<String, dynamic>;
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late Future<Map<String, dynamic>> studentFuture;
  // Shared state disimpan di parent: memicu prop drilling ke child berjenjang
  final Set<String> _favorites = {};

  @override
  void initState() {
    super.initState();
    studentFuture = loadStudentData();
  }

  void _toggleFavorite(String code) {
    setState(() {
      if (_favorites.contains(code)) {
        _favorites.remove(code);
      } else {
        _favorites.add(code);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Course Explorer - Tahap 2',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: SafeArea(
        child: FutureBuilder<Map<String, dynamic>>(
          future: studentFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            final data = snapshot.data!;
            final courses = data['courses'] as List<dynamic>;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: const Padding(
                      padding: EdgeInsets.all(14.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 26,
                            backgroundColor: Colors.indigo,
                            backgroundImage: AssetImage('assets/images/profile.jpg'),
                          ),
                          SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  studentName,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.indigo,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Text(
                                  'NIM: $studentId • Prop Drilling Demo',
                                  style: TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Child 1 menerima data favoriteCount dari parent
                  SummaryHeaderWidget(
                    totalCourses: courses.length,
                    favoriteCount: _favorites.length,
                  ),
                  const SizedBox(height: 12),
                  // Child 2 menerima favorites & callback melewati widget perantara (prop drilling)
                  Expanded(
                    child: CourseSectionContainer(
                      courses: courses,
                      favorites: _favorites,
                      onToggleFavorite: _toggleFavorite,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class SummaryHeaderWidget extends StatelessWidget {
  final int totalCourses;
  final int favoriteCount;

  const SummaryHeaderWidget({
    super.key,
    required this.totalCourses,
    required this.favoriteCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const Icon(Icons.book, color: Colors.indigo),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Courses', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      Text('$totalCourses Modul',
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.indigo)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const Icon(Icons.favorite, color: Colors.red),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Favorites', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      Text('$favoriteCount Dipilih',
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.red)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Wrapper perantara yang tidak memakai favorites, tetapi terpaksa meneruskannya (prop drilling)
class CourseSectionContainer extends StatelessWidget {
  final List<dynamic> courses;
  final Set<String> favorites;
  final ValueChanged<String> onToggleFavorite;

  const CourseSectionContainer({
    super.key,
    required this.courses,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Daftar Materi (Prop Drilling 3 Lapis)',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: CourseListView(
            courses: courses,
            favorites: favorites,
            onToggleFavorite: onToggleFavorite,
          ),
        ),
      ],
    );
  }
}

class CourseListView extends StatelessWidget {
  final List<dynamic> courses;
  final Set<String> favorites;
  final ValueChanged<String> onToggleFavorite;

  const CourseListView({
    super.key,
    required this.courses,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index] as Map<String, dynamic>;
        final code = course['code'] as String;
        return CourseItemCard(
          course: course,
          isFavorite: favorites.contains(code),
          onToggle: () => onToggleFavorite(code),
        );
      },
    );
  }
}

class CourseItemCard extends StatelessWidget {
  final Map<String, dynamic> course;
  final bool isFavorite;
  final VoidCallback onToggle;

  const CourseItemCard({
    super.key,
    required this.course,
    required this.isFavorite,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Icon(
          course['status'] == 'done' ? Icons.check_circle : Icons.sync,
          color: course['status'] == 'done' ? Colors.green : Colors.blue,
        ),
        title: Text(course['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('Kode: ${course['code']} • SKS: ${course['credits']}'),
        trailing: IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : Colors.grey,
          ),
          onPressed: onToggle,
        ),
      ),
    );
  }
}
