import 'package:flutter/material.dart';

class NotPage extends StatelessWidget {
  final List<Map<String, dynamic>> dersler = [
    {
      'Ders Adı': 'Sinyal İşleme',
      'Vize': 80,
      'Ödev': 85,
      'Final': 90,
      'Ortalama': 85,
      'Harf Notu': 'B',
    },
    {
      'Ders Adı': 'E-ticaret',
      'Vize': 75,
      'Ödev': 80,
      'Final': 85,
      'Ortalama': 80,
      'Harf Notu': 'C',
    },
    {
      'Ders Adı': 'Bilgisayar Mimarisi',
      'Vize': 85,
      'Ödev': 90,
      'Final': 88,
      'Ortalama': 88,
      'Harf Notu': 'B+',
    },
    {
      'Ders Adı': 'İşletim Sistemleri',
      'Vize': 70,
      'Ödev': 75,
      'Final': 80,
      'Ortalama': 75,
      'Harf Notu': 'C',
    },
    {
      'Ders Adı': 'Mobil Programlama',
      'Vize': 90,
      'Ödev': 92,
      'Final': 95,
      'Ortalama': 92,
      'Harf Notu': 'A',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notlar' ,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.indigo ,
      ),
      body: SingleChildScrollView(
        child: DataTable( //Tablo
          columns: [
            DataColumn(label: Text('Ders Adı')),
            DataColumn(label: Text('Vize')),
            DataColumn(label: Text('Ödev')),
            DataColumn(label: Text('Final')),
            DataColumn(label: Text('Ortalama')),
            DataColumn(label: Text('Harf Notu')),
          ],
          rows: dersler.map((ders) {
            return DataRow(cells: [
              DataCell(Text(ders['Ders Adı'])),
              DataCell(Text(ders['Vize'].toString())),
              DataCell(Text(ders['Ödev'].toString())),
              DataCell(Text(ders['Final'].toString())),
              DataCell(Text(ders['Ortalama'].toString())),
              DataCell(Text(ders['Harf Notu'])),
            ]);
          }).toList(),
        ),
      ),
    );
  }
}
