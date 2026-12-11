import 'package:flutter/material.dart';

class DerslerPage extends StatelessWidget {
  final List<Map<String, String>> dersler = [ //Ders Listesi
    {
      "title": "BIL 341 - Sinyal İşleme",
      "details": "PAZARTESİ :09:30 - 12:15",
      "ogretmen": " Öğretim Üyesi A",
      "dersIcerigi": "Sinyal İşleme Dersinin İçeriği",
    },

    {
      "title": "BIL 301 - Sistem Programlama",
      "details": "PAZARTESİ: 12:30 - 15:15",
      "ogretmen": " Öğretim Üyesi B",
      "dersIcerigi": "Sistem Programlama Dersinin İçeriği",
    },

    {
      "title": "BIL 461 - E-Ticaret",
      "details": "PERŞEMBE :15:30 - 17:15",
      "ogretmen": " Öğretim Üyesi C",
      "dersIcerigi": "E-ticaret Dersinin İçeriği",
    },
    {
      "title": "BIL 303 - Bilgisayar Mimarisi",
      "details": "CUMA :09:30 - 12:15",
      "ogretmen": " Öğretim Üyesi D",
      "dersIcerigi": "Bilgisayar Mimarisinin Dersinin İçeriği",
    },
    {
      "title": "BIL 365 - Mobil Programlama",
      "details": "CUMA: 14:30 - 17:15",
      "ogretmen": " Öğretim Üyesi E",
      "dersIcerigi": "Mobil Programlama Dersinin İçeriği",
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        title: Text('Dersler' ,
        style: TextStyle(
        color: Colors.white,
        ),
        ),
          backgroundColor: Colors.indigo ,
        ),

      body: ListView.builder(
        itemCount: dersler.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Card( //Kutunun Görsel Ayarlamaları
              elevation: 4.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: ListTile( //Kutu İçerisindeki Yazılar ve Görsel Ayarlamaları
                title: Text(
                  dersler[index]['title']!,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  dersler[index]['details']!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DersDetayPage(
                        title: dersler[index]['title']!,
                        details: dersler[index]['details']!,
                        ogretmen: dersler[index]['ogretmen']!,
                        dersIcerigi:dersler[index]['dersIcerigi']!,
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

class DersDetayPage extends StatelessWidget {
  final String title;
  final String ogretmen;
  final String details;
  final String dersIcerigi;

  DersDetayPage({
    required this.title,
    required this.ogretmen,
    required this.details,
    required this.dersIcerigi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            Card( // Ders Adı Kutusu
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "Ders Adı: $title",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            Card( // Diğer Bilgiler Kutusu
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        children: [
                          TextSpan(
                            text: "Dersi Veren Öğretim Elemanı: ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text: ogretmen,
                            style: TextStyle(fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8.0), // Boşluk
                    RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        children: [
                          TextSpan(
                            text: "Ders Saati: ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text: details,
                            style: TextStyle(fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8.0), // Boşluk
                    RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        children: [
                          TextSpan(
                            text: "Ders İçeriği: ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text: dersIcerigi,
                            style: TextStyle(fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}


