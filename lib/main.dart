import 'package:flutter/material.dart';

import 'pages/home.dart';
import 'pages/school.dart';
import 'pages/business.dart';
import 'pages/perfil.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: MyStatefulHomePage(),
    );
  }
}

class MyStatefulHomePage extends StatefulWidget {
  const MyStatefulHomePage({super.key});

  @override
  State<MyStatefulHomePage> createState() => _MyStatefulHomePageState();
}

class _MyStatefulHomePageState extends State<MyStatefulHomePage> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    SchoolPage(),
    BusinessPage(),
    PerfilPage(),
  ];

  static const List<String> _pageTitles = <String>[
    'Inicio',
    'Escuela',
    'Negocios',
    'Mi Perfil',
  ];


  static const List<Color> _pageColors = <Color>[
    Colors.deepPurple,
    Colors.green,
    Colors.orange,
    Colors.redAccent,
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
 
      appBar: AppBar(
        title: Text(_pageTitles[_selectedIndex]),
        backgroundColor: Colors.lightBlue,
      ),
      

      body: _pages.elementAt(_selectedIndex),
    
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'School',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Business',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        
        
        backgroundColor: Colors.lightBlue, 
        selectedItemColor: _pageColors[_selectedIndex], 
        unselectedItemColor: Colors.white.withOpacity(0.7), 
        type: BottomNavigationBarType.fixed, 
      ),
    );
  }
}