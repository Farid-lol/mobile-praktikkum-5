import 'package:flutter/material.dart';
import 'package:praktikum5/massage.dart';
import 'package:praktikum5/profile.dart';
import 'package:praktikum5/home.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MainPage(),
    );
  }
}


class MainPage extends StatefulWidget{
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>{
  int _selectedIndex = 0;

  final List<Widget> _page = const[
    HomePage(),MessagePage(),ProfilePage()
  ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: _page[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index){
          setState(() {
            _selectedIndex=index;
          });
        },
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Message'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Person'
          )
          
        ],
      ),
    );
  }



}


