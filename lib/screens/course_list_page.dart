import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';
import '../widgets/course_card.dart';
import '../widgets/error_view.dart';
import 'course_detail_page.dart';
import 'course_form_page.dart';

const String studentName = 'Komang Kynan Tristan Amandio';
const String studentId = '2415051040';

class CourseListPage extends StatefulWidget {
  final bool showFilter;

  const CourseListPage({super.key, this.showFilter = false});

  @override
  State<CourseListPage> createState() => _CourseListPageState();
}

class _CourseListPageState extends State<CourseListPage> {
  String _selectedFilter = 'all';

  Future<void> _confirmDelete(BuildContext context, Course course) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Course?'),
        content: Text('Yakin ingin menghapus "${course.title}" (${course.code})?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    final ok = await context.read<CourseProvider>().deleteCourse(course);
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? 'Course ${course.code} berhasil dihapus' : 'Gagal menghapus course'),
        backgroundColor: ok ? Colors.green : Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();

    final identityBanner = Card(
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
    );

    if (provider.isLoading) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            identityBanner,
            const Expanded(child: Center(child: CircularProgressIndicator())),
          ],
        ),
      );
    }

    if (provider.error != null) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            identityBanner,
            Expanded(
              child: ErrorView(
                message: provider.error!,
                onRetry: () => context.read<CourseProvider>().loadCourses(),
              ),
            ),
          ],
        ),
      );
    }

    final courses = _selectedFilter == 'all'
        ? provider.courses
        : provider.courses.where((c) => c.status == _selectedFilter).toList();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          identityBanner,
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CourseFormPage()),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.teal.shade50,
                foregroundColor: Colors.teal.shade800,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Tambah Course', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          if (widget.showFilter) ...[
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['all', 'done', 'active', 'planned'].map((status) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(status.toUpperCase()),
                      selected: _selectedFilter == status,
                      onSelected: (_) {
                        if (!mounted) return;
                        setState(() => _selectedFilter = status);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
          const SizedBox(height: 10),
          Expanded(
            child: courses.isEmpty
                ? const Center(child: Text('Data course belum tersedia'))
                : RefreshIndicator(
                    onRefresh: () => context.read<CourseProvider>().loadCourses(),
                    child: ListView.builder(
                      itemCount: courses.length,
                      itemBuilder: (context, index) {
                        final course = courses[index];
                        return CourseCard(
                          course: course,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CourseDetailPage(course: course),
                              ),
                            );
                          },
                          onEdit: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CourseFormPage(initialCourse: course),
                              ),
                            );
                          },
                          onDelete: () => _confirmDelete(context, course),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
