import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/tabs/quran_tab/quran_model.dart';
import 'package:islami_app/tabs/quran_tab/quran_view_details.dart';
import 'package:islami_app/tabs/quran_tab/sura_list_view_item.dart';

class SuraListView extends StatelessWidget {
  final String searchQuery;
  const SuraListView({
    super.key, required this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    final filteredIndexes = List.generate(SuraDetailsModel.arabicAuranSuras.length, (i) => i)
        .where((i) {
          final arabic = SuraDetailsModel.arabicAuranSuras[i].toLowerCase();
          final english = SuraDetailsModel.englishQuranSurahs[i].toLowerCase();
          final query = searchQuery.toLowerCase();
          return arabic.contains(query) || english.contains(query);
        })
        .toList();

    return ListView.separated(
        padding: EdgeInsets.only(top: 10.h),
        itemBuilder: (context, index) {
          final i = filteredIndexes[index];
          return InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              QranViewDetails.routeName,
              arguments: SuraDetailsModel(
                  arabicName: SuraDetailsModel.arabicAuranSuras[i],
                  englishName: SuraDetailsModel.englishQuranSurahs[i],
                  verses: i),
            ),
            child: Row(children: [
              SuraListViewItem(index: i),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    SuraDetailsModel.englishQuranSurahs[i],
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700),
                  ),
                  Text(
                    "${SuraDetailsModel.AyaNumber[i]} verses",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700),
                  )
                ],
              ),
              Spacer(),
              Text(
                SuraDetailsModel.arabicAuranSuras[i],
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700),
              )
            ]),
          );
        },
        separatorBuilder: (context, index) => Divider(
              indent: 64.w,
              endIndent: 64.w,
              thickness: 1,
            ),
        itemCount: filteredIndexes.length);
  }
}
