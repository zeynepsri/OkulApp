import 'package:flutter/material.dart';

class SinavlarPage extends StatelessWidget {
  final List<Map<String, String>> sinavlar = [
    {
      "title": "BIL 301 - Sistem Programlama",
      "details": "SINAV TARİHİ: 06/01/2025 SINAV SAATİ: 12:30",
    },
    {
      "title": "BIL 365 - Mobil Programlama",
      "details": "SINAV TARİHİ: 10/01/2025 SINAV SAATİ: 09:30",
    },
    {
      "title": "BIL 303 - Bilgisayar Mimarisi",
      "details": "SINAV TARİHİ: 10/01/2025 SINAV SAATİ: 16:30",
    },
    {
      "title": "BIL 341 - Sinyal İşleme",
      "details": "SINAV TARİHİ: 13/01/2025 SINAV SAATİ: 12:30",
    },

    {
      "title": "BIL 461 - E-Ticaret",
      "details": "SINAV TARİHİ: 14/01/2025 SINAV SAATİ: 10:30",
    },



  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sınavlar' ,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.indigo ,
      ),
      body: ListView.builder(
        itemCount: sinavlar.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Card(
              elevation: 4.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: ListTile(
                title: Text(
                  sinavlar[index]['title']!,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  sinavlar[index]['details']!,
                  style: TextStyle(
                      color: Colors.red,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SinavDetayPage(
                        title: sinavlar[index]['title']!,
                        details: sinavlar[index]['details']!,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class SinavDetayPage extends StatelessWidget {
  final String title;
  final String details;

  SinavDetayPage({required this.title, required this.details});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          details,
          style: TextStyle(fontSize: 16, height: 1.5),
        ),
      ),
    );
  }
}