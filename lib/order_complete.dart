import 'package:flutter/material.dart';
import 'package:fruit_salad_app/homepage.dart';

class OrderCompletePage extends StatelessWidget {
  const OrderCompletePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          
          SizedBox(height: 240,),

          Center(
            child: Image.asset("assets/images/done.png")),

            SizedBox(height: 40,),

            Text("Congratulatios",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold
            ),),
            SizedBox(height: 20,),
            
            Text(
              'Your order have been taken and \n is being attended to',
              style: TextStyle(
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
              ),
            SizedBox(height: 50,),

            ElevatedButton(
              
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFFA451),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                )
              ),

              onPressed: (){

            },
             child: Text("Track Your Order")),
             SizedBox(height: 30),

             OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Color(0xffFFA451),
                side: BorderSide(
                  color: Color(0xffFFA451),width: 2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                )
              ),
              onPressed: (){
                Navigator.pushReplacement(
                  context,
                   MaterialPageRoute(builder: (context)=> Homepage(username: "")));
              },
              child: Text("Continue shopping",style: TextStyle(fontSize: 16),)),

        ],
      ),
    );
  }
}