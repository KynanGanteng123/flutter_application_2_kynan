import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

const String studentName = 'Komang Kynan Tristan Amandio';
const String studentId = '2415051040';

/*
 * Identifikasi 5 State pada Course Explorer (Tahap 1):
 * 1. showDetail (expand/collapse info detail card) -> Local State
 * 2. localBookmark (penanda sementara per item)    -> Local State
 * 3. favorites (daftar course favorit)             -> Shared State
 * 4. courses (daftar mata kuliah dari JSON)        -> Shared State
 * 5. studentProfile (identitas nama & NIM)         -> Shared State
 */

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course Explorer - Tahap 1',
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

  @override
  void initState() {
    super.initState();
    studentFuture = loadStudentData();
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          child: Row(
            children: [
              Icon(icon, color: color, size: 26),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: color),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Course Explorer - Tahap 1',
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
            final int totalCredits =
                courses.fold(0, (sum, item) => sum + (item['credits'] as int));

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 26,
                            backgroundColor: Colors.indigo,
                            backgroundImage: AssetImage('assets/images/profile.jpg'),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  studentName,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.indigo,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'NIM: $studentId • Local State Demo',
                                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildSummaryCard('Courses', '${courses.length} Modul', Icons.book, Colors.indigo),
                      const SizedBox(width: 8),
                      _buildSummaryCard('Total SKS', '$totalCredits SKS', Icons.school, Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Daftar Materi (Tap untuk Local State Detail)',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      itemCount: courses.length,
                      itemBuilder: (context, index) {
                        final course = courses[index] as Map<String, dynamic>;
                        return CourseItemTile(
                          course: course,
                          initiallyExpanded: index == 0,
                        );
                      },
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

/// Widget dengan Local State menggunakan setState()
class CourseItemTile extends StatefulWidget {
  final Map<String, dynamic> course;
  final bool initiallyExpanded;

  const CourseItemTile({
    super.key,
    required this.course,
    this.initiallyExpanded = false,
  });

  @override
  State<CourseItemTile> createState() => _CourseItemTileState();
}

class _CourseItemTileState extends State<CourseItemTile> {
  late bool _showDetail;
  bool _isFavoriteLocal = false;

  @override
  void initState() {
    super.initState();
    _showDetail = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    final String title = widget.course['title'] ?? '';
    final String code = widget.course['code'] ?? '';
    final int credits = widget.course['credits'] ?? 0;
    final String status = widget.course['status'] ?? 'planned';

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          setState(() {
            _showDetail = !_showDetail;
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    status == 'done' ? Icons.check_circle : Icons.sync,
                    color: status == 'done' ? Colors.green : Colors.blue,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      _isFavoriteLocal ? Icons.favorite : Icons.favorite_border,
                      color: _isFavoriteLocal ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _isFavoriteLocal = !_isFavoriteLocal;
                      });
                    },
                  ),
                  Icon(_showDetail ? Icons.expand_less : Icons.expand_more),
                ],
              ),
              if (_showDetail) ...[
                const Divider(),
                Text(
                  'Kode: $code • SKS: $credits • Status: $status',
                  style: const TextStyle(fontSize: 12, color: Colors.black87),
                ),
                const SizedBox(height: 2),
                Text(
                  'Local State: _showDetail=$_showDetail, _isFavoriteLocal=$_isFavoriteLocal',
                  style: const TextStyle(fontSize: 11, color: Colors.indigo),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
