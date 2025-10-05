import 'package:flutter/material.dart';
import 'package:fruit_salad_app/basketlist.dart';
import 'package:fruit_salad_app/favlist.dart';
import 'package:fruit_salad_app/widgets/alliteamsCard.dart';
import 'package:fruit_salad_app/widgets/favoriteButton.dart';
import 'package:fruit_salad_app/widgets/iteamWidgetCard.dart';
import  'package:fruit_salad_app/widgets/recomendedProduct.dart';
import 'package:fruit_salad_app/widgets/tabberWidget.dart';

class Homepage extends StatelessWidget {
 // final String username; required this.username

  const Homepage({super.key,});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;
    


    return Scaffold(

      appBar: AppBar(
        toolbarHeight: 70,

        actions: [

          Padding(
            padding: const EdgeInsets.only(right: 20,top: 15),
            child: InkWell(
              onTap: () {
                Navigator.push(context,
                 MaterialPageRoute(builder: (context)=> FavListPage(favlist: favlist,)));
              },
              child: Column(
                children: [
                  Icon(Icons.favorite,color: Color(0xffFFA451),),
                  Text('Fav'),
                ],
              )
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.only(right: 20,top: 15),
            child: InkWell(
              onTap: () {
                Navigator.push(context,
                 MaterialPageRoute(builder:
                  (context)=> MyBasketPage( basketList: basketList)
                ));
              },
              child: Column(
                children: [
                  Icon(Icons.shopping_bag_outlined,color: Color(0xffFFA451),),
                  Text('My Basket'),

                ],
              )
            ),
          ),

        ], 

      ), 

      drawer: Drawer(),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.all(20),
            height: size.height * 0.1,
            width: size.width *0.8,
            child: RichText(text: TextSpan(
              style: TextStyle(fontSize: 20, color: Colors.black),
              text: "Hello username",
              children: [
              
              TextSpan(text: " What fruit salad combo do you want today?",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: "Brandon"
                
              ))
            ]),)
          ),
      
          Row(
            children: [
              Container(
                margin: EdgeInsets.only(left: 15),
                padding: EdgeInsets.only(left: 10),
                height: size.height * 0.07,
                width: size.width * 0.75,
      
                child: TextFormField(
                   decoration: InputDecoration(
              hintText: 'Search for fruit salad combos',hintStyle: TextStyle(
                fontSize: 14,
              ),
              filled: true,
              fillColor: Color(0xffF3F4F9),
              prefixIcon: Icon(Icons.search),
              enabledBorder: OutlineInputBorder(
             borderSide: BorderSide(style: BorderStyle.none),
             borderRadius: BorderRadius.circular(16),
              ),
            
            )
            ),
                ),
      
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: IconButton(
                onPressed: (){},
                 icon: Icon(Icons.manage_search),
                 iconSize: size.width * 0.08,),
            )
              
            ],
          ),
      
          SizedBox(height: 20,),
      
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              'Recomended Combo',
              style: 
               TextStyle(
                
              fontSize: 24,
              fontWeight: FontWeight.w500
            ),),
          ),
      
          SizedBox(height: 10,),
      
          SizedBox(
            height: size.height * 0.25,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              itemBuilder: (context,index){
              return Padding(
                padding: const EdgeInsets.only(left: 20),
                child: IteamWidgetCard(
                  index: index,
                  name: products[index].name,
                   image: products[index].image,
                    price: products[index].price, 
                    ),
              );
            }, 
            ),
          ),
      
          SizedBox(height: 10,),
      
        SingleChildScrollView(
          child: SizedBox(
            height: size.height * 0.29,
            width: double.infinity,
           
            child: TabBerPage(),
          ),
        )
      
      
      
        ],
      ),

    );
  }
}





