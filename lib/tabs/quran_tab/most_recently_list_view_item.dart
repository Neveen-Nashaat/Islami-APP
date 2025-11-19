// most_recently_list_view_item.dart
import 'package:flutter/material.dart';
import 'package:islami_app/app_colors.dart';

class MostRecentlyListViewItem extends StatefulWidget {
  const MostRecentlyListViewItem({super.key});

  @override
  State<MostRecentlyListViewItem> createState() => _MostRecentlyListViewItemState();
}

class _MostRecentlyListViewItemState extends State<MostRecentlyListViewItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 283,
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.PrimaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Padding(
          padding: const EdgeInsets.only(left: 17),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Al-Anbiya",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.w700),
              ),
              Text(
                "الأنبياء",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.w700),
              ),
              Text(
                "112 Verses",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w700),
              )
            ],
          ),
        ),
        Spacer(),
        Image.asset(
          'assets/images/photos/img_most_recent.png',
          width: 153,
          fit: BoxFit.cover,
        )
      ]),
    );
  }
}
