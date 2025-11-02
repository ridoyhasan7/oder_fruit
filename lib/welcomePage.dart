import 'package:flutter/material.dart';
import 'package:fruit_salad_app/authentication.dart';

class Welcomepage extends StatelessWidget {
   const Welcomepage({super.key});

  @override
  Widget build(BuildContext context) {

      final size = MediaQuery.of(context).size;

    return Scaffold(

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: size.height * 0.6,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xffFFA451)
            ),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 34),
              child: Image.asset('assets/images/welcome.png',alignment: Alignment.bottomCenter,),
            ),
          ),

          SizedBox(height: 20,),

          Container(
            margin: EdgeInsets.all(24),
            height: size.height * 0.25,
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Get The Freshest Fruit Salad Combo',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600
                  )),

                SizedBox(height: 8,),

                Text("We deliver the best and freshest fruit salad in town. Order for a combo today!!!",
                style: TextStyle(fontSize: 16),),

                Spacer(),
                
                SizedBox(
                  width: double.infinity,
                  height: size.height * 0.065,
                  child: ElevatedButton(
                   style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFFA451),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    )
                   ),
                    onPressed: (){
                      Navigator.pushReplacement(context,
                       MaterialPageRoute(
                        builder: (context)=> AuthenticationPage()));

                    }, child: Text(
                      "Let's Continue",
                      style: TextStyle(
                        color: Colors.white),
                        )
                        )),

              ],
            ),
          )

        ],
      )
    );
}
}