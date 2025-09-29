

import 'package:clean_architecture_posts_app/explre/presentation/pages/explore_page.dart';
import 'package:clean_architecture_posts_app/favorite/presentation/pages/favorite_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return _HomePage();
  }
}

class _HomePage extends State<HomePage>{
  
  int _selectedIndex = 0;

  static  final List<Widget> _pages = <Widget>[
  const ExplorePage(),
  const Icon(
    Icons.camera,
    size: 150,
    color: Colors.black,
  ),
  const FavoritePage(),
  const Icon(
    Icons.chat,
    size: 150,
    color: Colors.black,
  ),
];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
    items: const <BottomNavigationBarItem>[
      BottomNavigationBarItem(
        icon: Icon(Icons.search,),
        label: 'Explore',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.view_comfortable_rounded,),
        label: 'Updates',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.favorite_border, ),
        label: 'Favorites',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.more_vert,),
        label: 'More',
      ),
    ],
    currentIndex: _selectedIndex, //New
  onTap: _onItemTapped, 
  ),
    );
  }


  void _onItemTapped(int index) {
  setState(() {
    _selectedIndex = index;
  });
}

}