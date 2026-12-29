import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/pages/bottom/appointment_page.dart';
import 'package:wait_wise/pages/bottom/explore_page.dart';
import 'package:wait_wise/pages/bottom/home_page.dart';
import 'package:wait_wise/pages/bottom/profile_page.dart';

class CustomerDashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CustomerDashboardPage> createState() => _CustomerDashboardPageState();
}

class _CustomerDashboardPageState extends State<CustomerDashboardPage> {
  int _selectedIndex = 0;

  List<Widget> bottomButtonPage = [
    HomePage(),
    ExplorePage(),
    AppointmentPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: bottomButtonPage),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: "Appointment",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color.fromARGB(255, 212, 203, 203),
        selectedItemColor: Theme.of(context).colorScheme.secondary,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
