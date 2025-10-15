import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NearDoctorWidget extends StatelessWidget {
  const NearDoctorWidget({super.key, required this.name, required this.specialty, required this.image, required this.time, required this.review});

  final String name;
  final String specialty; 
  final String image;
  final String review;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Colors.white,
        clipBehavior: Clip.hardEdge,
         child: Padding(
          padding: const EdgeInsets.all(16),
           child: InkWell(
            child: SizedBox (
              width: 400,
              height: 110,
              child: (
                Column(
                  children: [
                    Row(
                      children: [
                        Image.asset('assets/images/img_joseph.png'),
                        SizedBox( width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              specialty,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black,
                              ),
                            )
                          ],
                        ),
                        SizedBox(width: 50),
                        Row(
                          children: [
                            const Icon(
                              FontAwesomeIcons.locationDot,
                            ),
                            Text(
                              '1.2 KM'
                            ),
                          ],
                        ),
                      ],
                    ), // Image, name, title

                     SizedBox(height: 35),
                     Row(
                       children: [
                         Row(
                          children: [
                             const Icon(
                               FontAwesomeIcons.star,
                               color: Colors.yellow,
                               size: 17,
                            ),
                            SizedBox( width: 5),
                            Text(
                              review,
                              style: TextStyle(
                                color: Colors.yellow,
                              ),
                            )
                          ],
                        ), // Date
                        
                        SizedBox( width: 25),
                        Row(
                          children: [
                             const Icon(
                               FontAwesomeIcons.clock,
                               color: Colors.blue,
                               size: 17,
                            ),
                            SizedBox( width: 5),
                            Text(
                              time,
                              style: TextStyle(
                                color: Colors.blue,
                              ),
                            )
                          ],
                        )
                      ],
                    ), 
                  ],
                )
              ),
            ),
          ),
        ),
      )
    );
  }
}