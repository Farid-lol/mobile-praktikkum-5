import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Stack(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xff90D2FD),
            alignment: const Alignment(0,-0.79),
            child: const Text(
              'Beranda',
              style: TextStyle(
                fontSize: 20,
                fontWeight:  FontWeight.bold,
                color: Colors.white
              ),
            ),
          ),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height*0.5,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:  BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32)
                )
              ),
              padding: const EdgeInsets.symmetric(horizontal: 32,vertical: 40),
              child: Column(
                children: [
                  const Text(
                    'PPB Mpdul 5!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight:  FontWeight.bold,
                      color:  Colors.blue
                    ),
                  ),
                  const Spacer(),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'random text 1',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black
                        ),
                      ),
                      Text(
                        'random text 2',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Text(
                    'hari in',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey
                    ),
                  )
                ],
              ),
            ),
          )
        ]
    ));
  }
}