import 'package:flutter/material.dart';

class DerslerPage extends StatelessWidget {
  final List<Map<String, String>> dersler = [
    {
      "title": "BIL 303 - Bilgisayar Mimarisi",
      "details": "CUMA :09:30 - 12:15",
    },
    {
      "title": "BIL 365 - Mobil Programlama",
      "details": "CUMA: 14:30 - 17:15",
    },
    {
      "title": "BIL 301 - Sistem Programlama",
      "details": "PAZARTESİ: 12:30 - 15:15",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Verilen Dersler' ,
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
            child: Card(
              elevation: 4.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: ListTile(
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
  final String details;

  DersDetayPage({required this.title, required this.details});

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