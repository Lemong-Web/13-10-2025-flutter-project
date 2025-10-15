import 'package:flutter/widgets.dart';

class CategoryWidget extends StatefulWidget {
  const CategoryWidget({super.key, required this.icon, required this.name});
  
  final String icon;
  final String name;

  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xffFAFAFA),
              ),
              child: Center(
                child: Image.asset(
                  widget.icon,
                  width: 20,
                  height: 20,
                ),
              ),
            ),
            SizedBox(height: 4,),
            Text(
              widget.name,
              style: TextStyle(
                color: Color(0xff8696BB)
              ),
            ),
          ],
        ),
      ],
    );
  }
}