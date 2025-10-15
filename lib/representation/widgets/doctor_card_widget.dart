import 'package:flutter/material.dart';
import 'package:flutter_application_doctorapp/representation/widgets/dash_line_widget.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DoctorCardWidget extends StatelessWidget {
  const DoctorCardWidget({super.key, required this.name, required this.title, required this.date, required this.time, required this.image});

  final String name;
  final String title;
  final String image;
  final String date;
  final String time;
   
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Colors.blue,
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
                        Image.asset('assets/icons/icon_doctor1.png'),
                        SizedBox( width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white,
                              ),
                            )
                          ],
                        )
                      ],
                    ),

                    DashLineWidget(), // Image, name, title
                     SizedBox(height: 35),
                     Row(
                       children: [
                         Row(
                          children: [
                             const Icon(
                               FontAwesomeIcons.calendar,
                               color: Colors.white,
                               size: 17,
                            ),
                            SizedBox( width: 5),
                            Text(
                              date,
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            )
                          ],
                        ), // Date
                        
                        SizedBox( width: 20),
                        Row(
                          children: [
                             const Icon(
                               FontAwesomeIcons.clock,
                               color: Colors.white,
                               size: 17,
                            ),
                            SizedBox( width: 5),
                            Text(
                              time,
                              style: TextStyle(
                                color: Colors.white,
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