import 'package:flutter/material.dart';
import 'package:prime_capital/home.dart';
import 'package:prime_capital/about.dart';
import 'package:prime_capital/projects.dart';
import 'package:prime_capital/settings.dart';


class IndexPage extends StatefulWidget {
  const IndexPage({super.key});

  @override
  State<IndexPage> createState() => _IndexPageState();
}

class _IndexPageState extends State<IndexPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
     HomePage(), // صفحة المحتوى الرئيسية
     ProjectsPage(),
     AboutPage(),
     SettingsPage(),
  ];

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'HOME';
      case 1:
        return 'PROJECTS';
      case 2:
        return 'ABOUT US';
      case 3:
        return 'SETTINGS';
      default:
        return '';
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
  title: Text(
    _getTitle(_selectedIndex),
    style: const TextStyle(
      color: Colors.white,   // يخلي النص أبيض
    ),
  ),
  backgroundColor: const Color(0xFF0D1B2A), // الخلفية تبقى كما هي
  iconTheme: const IconThemeData(
    color: Colors.white,     // يخلي سهم الرجوع وأي أيقونة بالـ AppBar أبيض
  ),
),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: const Color(0xFF0D1B2A),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "HOME"),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: "PROJECTS"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "ABOUT US"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "SETTINGS"),
        ],
      ),
    );
  }
}
