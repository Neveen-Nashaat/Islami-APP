// most_recently_list_view.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'most_recently_list_view_item.dart';

class MostRecentlyListView extends StatelessWidget {
  const MostRecentlyListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal, 
      itemCount: 10,  
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(right: 10.w),  
          child: MostRecentlyListViewItem(),
        );
      },
    );
  }
}
