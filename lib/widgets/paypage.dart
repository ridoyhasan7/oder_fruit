import 'package:flutter/material.dart';
import 'package:fruit_salad_app/order_complete.dart';

class PayWithCard extends StatelessWidget {
  const PayWithCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
           padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 35), // cross icon er jonne space
              const Text(
                "Card Holders Name",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: "Enter full name",
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
               SizedBox(height: 16),
              const Text(
                "Card Number",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "1234 5678 9012 1314",
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Expanded(
                     child: Column(
                       children: [
                         const Text(
                               "Expiry Date",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                   fontSize: 16),),
                     
                                   const SizedBox(height: 8),
                     
                                   TextField(
                                     decoration: InputDecoration(
                                       hintText: "10/32",
                                       filled: true,
                                       fillColor: Colors.grey.shade200,
                                       contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                                       ),
                                       border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                                       ),
                                     ),
                                   ),
                                   ],
                                   ),
                   ),

              SizedBox(width: 80,),

               Expanded(
                 child: Column(
                   children: [
                     const Text(
                      "CCV",
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),),
                 
                               const SizedBox(height: 8),
                 
                               TextField(
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: "123",
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                               ),
                  ],),
               ),
                ],
              ),
              const SizedBox(height: 20),
              
              Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xffFFA451),
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12))
                ),
                child: Center(
                  child: ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(
                        context,
                         MaterialPageRoute(
                          builder: (context)=> OrderCompletePage()));
                  },
                   child: Text("Done Order")),
                ),
              )
            ],
          ),
        ),

        // === Floating Cross Icon ===
        Positioned(
          top: -68,
          left: 0,
          right: 0,
          child: Center(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                height: 56,
                width: 56,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close,
                  color: Colors.deepPurple,
                  size: 28,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
