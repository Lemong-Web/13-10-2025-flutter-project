import 'package:flutter/material.dart';
import 'package:flutter_application_doctorapp/core/constance/dimensions_constants.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget({super.key, required this.data, this.onTap, this.color});

  final String data;
  final Function()? onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    // GestureDetector dùng để bắt sự kiện tương tác của người dùng rồi xử lý
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: kDefaultPadding),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(kMediumPadding),
        ),
        alignment: Alignment.center,
        child: Text(
          data,
        ),
      ),
    );
  }
}