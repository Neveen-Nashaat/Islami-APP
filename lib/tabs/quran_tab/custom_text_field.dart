import 'package:flutter/material.dart';
import 'package:islami_app/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final Function(String)? onChanged; 

  const CustomTextField({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: AppColors.PrimaryColor,
      style: TextStyle(color: AppColors.PrimaryColor),
      decoration: InputDecoration(
        hintText: 'Sura name',
        hintStyle: const TextStyle(
            color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
        prefixIcon: Image.asset('assets/images/icons/ic_book.png',
            color: AppColors.PrimaryColor),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.PrimaryColor)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.PrimaryColor)),
      ),
      onChanged: onChanged, 
    );
  }
}
