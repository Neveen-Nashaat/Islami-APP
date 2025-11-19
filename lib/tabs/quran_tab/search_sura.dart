import 'package:flutter/material.dart';
import 'package:islami_app/tabs/quran_tab/quran_model.dart';
import 'quran_view_details.dart'; 

class SearchSurahPage extends StatefulWidget {
  const SearchSurahPage({super.key});

  @override
  State<SearchSurahPage> createState() => _SearchSurahPageState();
}

class _SearchSurahPageState extends State<SearchSurahPage> {
  List<SuraDetailsModel> allSuras = [];
  List<SuraDetailsModel> filteredSuras = [];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < SuraDetailsModel.arabicAuranSuras.length; i++) {
      allSuras.add(SuraDetailsModel(
        arabicName: SuraDetailsModel.arabicAuranSuras[i],
        englishName: SuraDetailsModel.englishQuranSurahs[i],
        verses: int.parse(SuraDetailsModel.AyaNumber[i]),
      ));
    }
    filteredSuras = allSuras;
  }

  void searchSurah(String query) {
    query = query.toLowerCase();
    setState(() {
      filteredSuras = allSuras.where((sura) {
        return sura.arabicName.contains(query) ||
            sura.englishName.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Surah")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                  labelText: "Search",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.search)),
              onChanged: searchSurah,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredSuras.length,
              itemBuilder: (context, index) {
                final sura = filteredSuras[index];
                return ListTile(
                  title: Text("${sura.arabicName} - ${sura.englishName}"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QranViewDetails(model: sura),
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
