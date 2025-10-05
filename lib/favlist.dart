import 'package:flutter/material.dart';
import 'package:fruit_salad_app/widgets/alliteamsCard.dart';
import 'package:fruit_salad_app/widgets/favoriteButton.dart';

class FavListPage extends StatefulWidget {
  final List <AllProduct> favlist ;
   FavListPage({super.key, required this.favlist});

  @override
  State<FavListPage> createState() => _FavListPageState();
}

class _FavListPageState extends State<FavListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
        backgroundColor: Color(0xffFFA451),
        title: Text("My Basket",style: TextStyle(color: Colors.white)),),
      
      body: favlist.isEmpty 
            ? Center(child: Text('Your Favorite List is Empty \n Please Love somthing 🙂'),)
            : ListView.builder(
              itemCount: favlist.length,
              itemBuilder: (context , index){
                AllProduct iteam = favlist[index];
                return ListTile(
                  leading: Image.asset(iteam.image,height: 40,width: 40,),
                  title: Text(iteam.name),
                  subtitle: Text("2 packs"),
                  trailing: Text(iteam.price),
                );

              })
    );
  }
}