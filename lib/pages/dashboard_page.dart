import 'package:material_ui/material_ui.dart';

import 'bottom_pages/area_of_circle_page.dart';
import 'bottom_pages/arithmetic_operations_page.dart';
import 'bottom_pages/simple_interest_page.dart';
import 'bottom_pages/student_details_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final List<String> _titles = const [
    'Area Of Circle',
    'Arithmetic Operations',
    'Simple Interest',
    'Student Details',
  ];

  final List<Widget> _pages = const [
    AreaOfCirclePage(),
    ArithmeticOperationsPage(),
    SimpleInterestPage(),
    StudentDetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Area',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'Interest'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Students'),
        ],
      ),
    );
  }
}
