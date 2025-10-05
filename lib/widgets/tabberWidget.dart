import 'package:flutter/material.dart';

import 'package:fruit_salad_app/widgets/tabBarIteamList.dart';


class TabBerPage extends StatefulWidget {
  const TabBerPage({super.key});

  @override
  State<TabBerPage> createState() => _TabBerState();
}

class _TabBerState extends State<TabBerPage> {

  @override
  Widget build(BuildContext context) {

    // final tab1iteam = TabBarIteam(itemCount: allProducts.length,);
    // final tab2iteam = TabBarIteam(itemCount: allProducts.first,);
    // final tab3iteam = TabBarIteam(itemCount: allProducts.last,);
    // final tab4iteam = TabBarIteam(itemCount: allProducts.single,);

    return DefaultTabController(
      length: 4, 
      child: Column(
      children: [
        TabBar(
          indicatorColor: Colors.amber,
          dividerColor: Colors.transparent,
          labelColor: Colors.deepPurple,
          unselectedLabelColor: Colors.deepPurple.shade200,
          tabAlignment: TabAlignment.fill,
          labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: "Brandon"),
          unselectedLabelStyle: TextStyle(fontSize: 14, fontFamily: "Brandon"),
            tabs: [
            
            Tab(text: "Hottest",),
            Tab(text: "Populer",),
            Tab(text: "New",),
            Tab(text: 'Hot',),
          ],
        ),
        Expanded(
          child: TabBarView(children: [
            TabBarIteam(),
            Center(child: Text("Will be Added soon")),
            Center(child: Text("Will be Added soon")),
            Center(child: Text("Will be Added soon")),
          ]),
        )
      ],
    ));
  }
}