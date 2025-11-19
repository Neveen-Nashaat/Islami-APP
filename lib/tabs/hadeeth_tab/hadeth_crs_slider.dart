import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/tabs/hadeeth_tab/hadeth_model.dart';

class HadethCarouselSlider extends StatelessWidget {
  const HadethCarouselSlider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: CarouselSlider.builder(
        itemCount: HadethModel.hadethList.length,
        itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
            Container(
          width: 313,
          height: 613.h,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                'assets/images/photos/hadeth_card_bc.png',
              ),
              fit: BoxFit.fill,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: HadethModel.hadethList[itemIndex].content.isEmpty
              ? Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      SizedBox(height: 42),
                      Text(
                        HadethModel.hadethList[itemIndex].title,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Center(
                            child: Text(
                              HadethModel.hadethList[itemIndex].content.join("\n"),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Amiri', 
                                color: Colors.black87,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                height: 1.5, // line spacing
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
        options: CarouselOptions(
          height: height * 0.6,
          aspectRatio: 16 / 9,
          viewportFraction: 0.8,
          initialPage: 0,
          reverse: false,
          autoPlayInterval: Duration(seconds: 3),
          autoPlayAnimationDuration: Duration(milliseconds: 800),
          enlargeCenterPage: true,
          enlargeFactor: 0.3,
          scrollDirection: Axis.horizontal,
        ),
      ),
    );
  }
}
