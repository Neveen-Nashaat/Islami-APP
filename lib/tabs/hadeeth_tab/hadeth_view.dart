import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/tabs/hadeeth_tab/hadeth_crs_slider.dart';
import 'package:islami_app/tabs/hadeeth_tab/hadeth_model.dart';


class HadethView extends StatefulWidget {
  const HadethView({super.key});

  @override
  State<HadethView> createState() => _HadethViewState();
}

class _HadethViewState extends State<HadethView> {
  @override
  void initState() {
    loadHadeth();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/images/photos/background_hadeth.png',
            ),
            fit: BoxFit.fill),
      ),
      child: Column(
        children: [
          Image.asset('assets/images/photos/img_header.png'),
          SizedBox(height: 55),
          HadethCarouselSlider(),
        ],
      ),
    );
  }

  loadHadeth() async {
    for (int i = 1; i <= 50; i++) {
      String content =
          await rootBundle.loadString('assets/files/hadeeth/h$i.txt');
      List<String> lines = content.split('\n');
      String title = lines[0];
      lines.removeAt(0);
      HadethModel.hadethList.add(HadethModel(content: lines, title: title));
    }

    setState(() {});
  }
}