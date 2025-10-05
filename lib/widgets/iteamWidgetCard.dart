import 'package:flutter/material.dart';
import 'package:fruit_salad_app/widgets/alliteamsCard.dart';
import 'package:fruit_salad_app/widgets/favoriteButton.dart';


class IteamWidgetCard extends StatelessWidget {

  final String name ;
  final String image;
  final String price;
  final int index ;


   IteamWidgetCard({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
       Card(
        child: Container(
            //padding: EdgeInsets.all(10),
            margin: EdgeInsets.all(10),
            width: 160,
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
               Image.asset(image),
               Spacer(),
               Text(
                name,
                style: TextStyle(
                   fontWeight: FontWeight.bold 
                   )
                   ),

                   Spacer(),
                   
                   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Text(
                        price,
                        style: TextStyle(
                          color: Color(0xffFFA451),
                          fontSize: 18
                          ),),

                       IconButton(onPressed: (){
                        
                       }, icon: Icon(Icons.add),
                       color: Color(0xffF08626),
                     iconSize: 25,style: ButtonStyle(
                       backgroundColor: WidgetStatePropertyAll(Color(0xffFFF2E7)))
                       )
                     ],
                   )
             ],
           ),
          ), 
          ),
          Positioned(
          top: 2,
          right: 2,
          child:Favoritebutton(
            onPressed: (){
              
            },
          )),
          ]
    );
  }
}