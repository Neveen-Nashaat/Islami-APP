import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/app_colors.dart';
import 'package:islami_app/tabs/quran_tab/quran_model.dart';

class QranViewDetails extends StatefulWidget {
  static const String routeName = '/QranViewDetails';
  final SuraDetailsModel model;

  const QranViewDetails({super.key, required this.model});

  @override
  State<QranViewDetails> createState() => _QranViewDetailsState();
}

class _QranViewDetailsState extends State<QranViewDetails> {
  List<String> sura = [];

  @override
  void initState() {
    super.initState();
int suraIndex = SuraDetailsModel.arabicAuranSuras.indexOf(widget.model.arabicName);
getSura('assets/files/quran/${suraIndex + 1}.txt');


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.SecondaryColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.PrimaryColor),
        backgroundColor: AppColors.SecondaryColor,
        title: Text(
          widget.model.englishName,
          style: TextStyle(color: AppColors.PrimaryColor),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage('assets/images/photos/qran_details_bc.png'),
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 8),
            Text(
              widget.model.arabicName,
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.PrimaryColor),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: sura.length,
                itemBuilder: (context, index) => Text(
                  "[${index + 1}] ${sura[index]}",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.PrimaryColor,
                    fontSize: 24,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void getSura(String path) async {
    String content = await rootBundle.loadString(path);
    sura = content.split("\n");
    setState(() {});
  }
}
