import 'package:flutter/material.dart';
import 'package:flutter_application_doctorapp/representation/widgets/button_widget.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class UpcomingScheduleWidget extends StatelessWidget {
  const UpcomingScheduleWidget({super.key, required this.name, required this.title, required this.image, required this.date, required this.time});

  final String name;
  final String title;
  final String image;
  final String date;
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
              height: 160,
              child: (
                Column(
                  children: [
                    Row(
                      children: [
                        Image.asset(image),
                        SizedBox( width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black,
                              ),
                            )
                          ],
                        )
                      ],
                    ), // Image, name, title

                     SizedBox(height: 35),
                     Row(
                       children: [
                         Row(
                          children: [
                             const Icon(
                               FontAwesomeIcons.calendar,
                               color: Colors.black,
                               size: 17,
                            ),
                            SizedBox( width: 5),
                            Text(
                              date,
                              style: TextStyle(
                                color: Colors.black,
                              ),
                            )
                          ],
                        ), // Date
                        
                        SizedBox( width: 20),
                        Row(
                          children: [
                             const Icon(
                               FontAwesomeIcons.clock,
                               color: Colors.black,
                               size: 17,
                            ),
                            SizedBox( width: 5),
                            Text(
                              time,
                              style: TextStyle(
                                color: Colors.black,
                              ),
                            )
                          ],
                        ),
                      ],
                    ), 
                     SizedBox(height: 7),
                        TextButton(
                          style: TextButton.styleFrom (
                            backgroundColor: Color(0xff63B4FF).withOpacity(0.3),
                            minimumSize: Size(295, 39),
                            side: BorderSide(width: 2, color: Colors.white),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)
                            ),
                          ),
                          onPressed: () {
                          },
                          child: Text(
                            'Detail',
                             style: TextStyle(
                              color: Color(0xff4894FE),
                             ),
                          )
                        )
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