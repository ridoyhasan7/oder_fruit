import 'package:flutter/material.dart';
import 'package:fruit_salad_app/homepage.dart';

// ignore: must_be_immutable
class AuthenticationPage extends StatelessWidget {

  TextEditingController nameController = TextEditingController();

   AuthenticationPage({super.key});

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
              child: Image.asset('assets/images/welcome2.png',alignment: Alignment.bottomCenter,),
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
                Text('What is your firstname?',
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),

                SizedBox(height: 16,),

                TextFormField(
                  controller: nameController,
                    decoration: InputDecoration(

                    filled: true,
                    fillColor: Color(0xffF3F1F1),

                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(style: BorderStyle.none),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    
                    hintText: "Your First Name"
                  ),
                ),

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
                      String name = nameController.text.trim();
                      if (name.isNotEmpty) {
                        Navigator.pushReplacement(context,
                       MaterialPageRoute(
                        builder:
                         (context)=> Homepage(username: name, )));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Please Enter Your First Name')),
                        );
                      }
                      
                    }, child: Text(" Start Ordering ",
                    style: TextStyle(
                      color: Colors.white), )))
              ],
            ),
          )

        ],
      )
    );
  }
}