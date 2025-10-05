import 'package:flutter/material.dart';
import 'package:fruit_salad_app/widgets/alliteamsCard.dart';

class MyBasketPage extends StatelessWidget {
   MyBasketPage({
    super.key, required basketList,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0xffFFA451),
      appBar: AppBar(
        backgroundColor: Color(0xffFFA451),
        title: Text("My Basket",style: TextStyle(color: Colors.white)),),
      
      body: basketList.isEmpty 
            ? Center(child: Text('Your Basket is Empty \n Please Add somthing 🙂'),)
            : ListView.builder(
              itemCount: basketList.length,
              itemBuilder: (context , index){
                AllProduct iteam = basketList[index];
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