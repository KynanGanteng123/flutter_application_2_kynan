import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_2_kynan/main.dart';
import 'package:flutter_application_2_kynan/providers/course_provider.dart';
import 'package:flutter_application_2_kynan/repositories/course_repository.dart';
import 'package:flutter_application_2_kynan/services/course_service.dart';

void main() {
  testWidgets('Course Explorer v2 renders identity and navigation', (WidgetTester tester) async {
    final repo = CourseRepository(CourseService());
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CourseProvider(repo)..loadCourses(),
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Course Explorer v2'), findsOneWidget);
    expect(find.textContaining('2415051040'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Courses'), findsAtLeastNWidgets(1));
    expect(find.text('Favorites'), findsAtLeastNWidgets(1));
  });
}
