import 'package:flutter/material.dart';
import 'package:flutter_application_doctorapp/core/constance/dimensions_constants.dart';
import 'package:flutter_application_doctorapp/representation/screens/Schedule_screen.dart';
import 'package:flutter_application_doctorapp/representation/widgets/category_widget.dart';
import 'package:flutter_application_doctorapp/representation/widgets/doctor_card_widget.dart';
import 'package:flutter_application_doctorapp/representation/widgets/near_doctor_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routeName = '/home_scree';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final screen =[
    _buildHomeContent(),
    ScheduleScreen(),
    Center(child: Text('Message', style: TextStyle(fontSize: 60))),
    Center(child: Text('Profile', style: TextStyle(fontSize: 60))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: screen [currentIndex],
    // Move BottomNavigationBar to the bottomNavigationBar property of Scaffold
    bottomNavigationBar: BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue,
      currentIndex: currentIndex,
      showUnselectedLabels: false,
      onTap: (index) => setState(() => currentIndex = index),
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ), 
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_month),
          label: 'Schedule',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.message),
          label: 'Message',
        ),  
        BottomNavigationBarItem(
          icon: Icon(Icons.people_alt),
          label: 'Profile',
        ),  
      ]
    ),
  );
}
}

Widget _buildHomeContent() {
  return Padding(
        padding: const EdgeInsets.all(kMediumPadding),
        child: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Hello,',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        'Hi James',
                          style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      )
                    ],
                  ),
                  Spacer(),
                  Image.asset('assets/icons/icon_user.png')
                ],
              ),

            SizedBox(height: 20),

              DoctorCardWidget(      
                name: 'Dr. Imran Syahir',
                title: 'General Doctor',
                date: 'Sunday, 12 June',
                time: '11:00 - 12:00 AM',
                image: 'assets/icons/icon_doctor1.png',
              ),
            
          SizedBox( height: 15),

          TextField(
              decoration: InputDecoration(
               filled: true,
               fillColor: Color(0xffFAFAFA),
               prefixIcon: Icon(Icons.search, color: Color(0xff8696BB),),
               hintText: 'Search doctor or health issue',
               hintStyle: TextStyle(color: Color(0xff8696BB)),
               border: OutlineInputBorder(),
               enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
               ),
               focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white)
               ),
              ),
            ),
            
        SizedBox(height: 10,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CategoryWidget(
              icon: 'assets/icons/icon_covide19.png',
              name: 'Covid 19'
            ),
            CategoryWidget(
              icon: 'assets/icons/icon_profile.png',
              name: 'Doctor'
            ),
             CategoryWidget(
              icon: 'assets/icons/icon_medicine.png',
              name: 'Medicine'
            ),
             CategoryWidget(
              icon: 'assets/icons/icon_hospital.png',
              name: 'Hospital'
            ),
          ],
        ),   
    
        SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: Text (
              'Near Doctor',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
            ),
          ),
        ),

            SizedBox(height: 6),
            NearDoctorWidget(
              name: 'Dr. Joseph Brostito',
              specialty: 'Dental Specialist',
              image: 'assets/images/img_joseph.png', 
              time: 'Open at 17:00',
              review: '4,8 (120 Reviews)'
              ),
            ],
          ),
        ),
      );
    }

