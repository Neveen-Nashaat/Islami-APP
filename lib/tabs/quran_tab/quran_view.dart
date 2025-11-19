import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/tabs/quran_tab/custom_text_field.dart';
import 'package:islami_app/tabs/quran_tab/most_recently_list_view.dart';
import 'package:islami_app/tabs/quran_tab/sura_list_view.dart';

class QranView extends StatefulWidget {
  const QranView({super.key});

  @override
  State<QranView> createState() => _QranViewState();
}

class _QranViewState extends State<QranView> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30.h),
          Center(
            child: Image.asset(
              'assets/images/photos/img_header.png',
            ),
          ),
          SizedBox(height: 21.h),
          CustomTextField(
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
          SizedBox(height: 20.h),
          Text(
            "Most Recently",
            style: TextStyle(
                color: Colors.white,
                fontSize: 22.sp,
                fontWeight: FontWeight.w700),
          ),
          Padding(
            padding: EdgeInsets.only(top: 10.h),
            child: SizedBox(
              height: 150.h,
              child: MostRecentlyListView(),
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            "Sura List",
            style: TextStyle(
                color: Colors.white,
                fontSize: 22.sp,
                fontWeight: FontWeight.w700),
          ),
          Expanded(
            child: SuraListView(
              searchQuery: searchQuery, 
            ),
          )
        ],
      ),
    );
  }
}
