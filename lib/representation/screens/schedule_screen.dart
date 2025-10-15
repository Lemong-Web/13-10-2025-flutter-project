import 'package:flutter/material.dart';
import 'package:flutter_application_doctorapp/representation/widgets/upcoming_schedule_widget.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SafeArea(
          child: Container(
            // Khoảng cách bên ngoài Container
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 75),
            // Khoảng cách bên trong Container
            // padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
            width: 255,
            height: 50,
            // decoration là thuộc tính dùng để điều chỉnh container
            decoration: BoxDecoration(
              color: Color(0xff63B4FF).withOpacity(0.3),
              borderRadius: BorderRadius.circular(30),
            ),
            alignment: Alignment.center,
            child: Text(
              'Upcoming schedule',
              style: TextStyle(
                color: Color(0xff4894FE),
                fontSize: 20,
              ),
            ),
          ),
        ),
       
        Expanded(
          child: SingleChildScrollView (
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  UpcomingScheduleWidget(
                  name:  'Dr. Joseph Brostito',
                  title: 'Dental Specialist', 
                  image: 'assets/images/img_joseph.png', 
                  date: 'Sunday, 12 June', 
                  time: '11:00 -12:00 AM'
                  ),
                  SizedBox(height: 7),
                  UpcomingScheduleWidget(
                  name:  'Dr. Bessie Coleman',
                  title: 'Dental Specialist', 
                  image: 'assets/icons/icon_bessie.png', 
                  date: 'Sunday, 12 June', 
                  time: '11:00 -12:00 AM'
                  ),
                  SizedBox(height: 7),
                  UpcomingScheduleWidget(
                  name:  'Dr. Babe Didrikson',
                  title: 'Dental Specialist', 
                  image: 'assets/icons/icon_babe.png', 
                  date: 'Sunday, 12 June', 
                  time: '11:00 -12:00 AM'
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}