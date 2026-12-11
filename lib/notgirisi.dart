import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class NotGirmePage extends StatefulWidget {
  @override
  _NotGirmePageState createState() => _NotGirmePageState();
}

class _NotGirmePageState extends State<NotGirmePage> {
  final List<String> dersler = [
    "BIL 303 - Bilgisayar Mimarisi",
    "BIL 365 - Mobil Programlama",
    "BIL 301 - Sistem Programlama",
  ];

  final List<String> ogrencilerBM = ["Ali", "Ayşe", "Fatma", "Mehmet", "Zeynep"];
  final List<String> ogrencilerMP = ["Sude", "Yaren", "Ali", "Mehmet", "Zeynep"];
  final List<String> ogrencilerSP = ["Begüm", "Hilal", "Ali", "Mehmet", "Zeynep", "Fatma"];

  String? selectedDers;
  Map<String, Map<String, Map<String, double>>> notlar = {};

  @override
  void initState() {
    super.initState();
    _loadNotlar();
  }

  // SharedPreferences ile Notlar Yüklenir
  _loadNotlar() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedData = prefs.getString('notlar');
    if (savedData != null) {
      setState(() {
        notlar = Map<String, Map<String, Map<String, double>>>.from(
          json.decode(savedData).map((k, v) => MapEntry(k, Map<String, Map<String, double>>.from(v))),
        );
      });
    }
  }

  // SharedPrefernces Not Kaydeder
  _saveNotlar() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('notlar', json.encode(notlar));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Notlar başarıyla kaydedildi!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Not Girişi',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ders Seçin:', style: TextStyle(fontSize: 18)),
            DropdownButton<String>(
              isExpanded: true,
              value: selectedDers,
              hint: Text('Ders Seçin'),
              items: dersler.map((String ders) {
                return DropdownMenuItem<String>(
                  value: ders,
                  child: Text(ders),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedDers = newValue;
                  if (selectedDers != null && !notlar.containsKey(selectedDers)) {
                    notlar[selectedDers!] = {};
                  }
                });
              },
            ),
            SizedBox(height: 20),
            if (selectedDers == 'BIL 303 - Bilgisayar Mimarisi') ...[
              _buildTable(ogrencilerBM),
            ],
            if (selectedDers == 'BIL 365 - Mobil Programlama') ...[
              _buildTable(ogrencilerMP),
            ],
            if (selectedDers == 'BIL 301 - Sistem Programlama') ...[
              _buildTable(ogrencilerSP),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTable(List<String> ogrenciler) { //Tablo Ayarlamaları
    return Column(
        children: [
        Table(
        border: TableBorder.all(),
    columnWidths: {
    0: FixedColumnWidth(100),
    1: FixedColumnWidth(60),
    2: FixedColumnWidth(60),
    3: FixedColumnWidth(60),
    4: FixedColumnWidth(80),
    },
    children: [
    TableRow(
    children: [
    Padding(
    padding: const EdgeInsets.all(8.0),
    child: Text('Öğrenci', style: TextStyle(fontWeight: FontWeight.bold)),
    ),
    Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text('Vize', style: TextStyle(fontWeight: FontWeight.bold)),
    ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('Ödev', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('Final', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('Ortalama', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    ],
    ),
      ...ogrenciler.map((ogrenci) {
        return TableRow(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(ogrenci),
            ),
            _buildNotInputField(ogrenci, 'Vize'),
            _buildNotInputField(ogrenci, 'Ödev'),
            _buildNotInputField(ogrenci, 'Final'),
            _buildAverageField(ogrenci),
          ],
        );
      }).toList(),
    ],
        ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: _saveNotlar,
            child: Text('Kaydet'),
          ),
        ],
    );
  }

  Widget _buildNotInputField(String ogrenci, String notTuru) {
    double? mevcutNot = notlar[selectedDers]?[ogrenci]?[notTuru];
    return SizedBox(
      width: 60,
      child: TextField(
        decoration: InputDecoration(
          labelText: '', //
          border: OutlineInputBorder(),
        ),
        keyboardType: TextInputType.number,
        onChanged: (value) {
          setState(() {
            // Parse and store the grade in the map.
            notlar[selectedDers!] ??= {};
            notlar[selectedDers!]![ogrenci] ??= {};
            notlar[selectedDers!]![ogrenci]![notTuru] = double.tryParse(value) ?? 0;
          });
        },
        controller: TextEditingController(text: mevcutNot?.toString()), // Set the initial value
      ),
    );
  }

  Widget _buildAverageField(String ogrenci) {
    double vize = notlar[selectedDers]?[ogrenci]?['Vize'] ?? 0;
    double odev = notlar[selectedDers]?[ogrenci]?['Ödev'] ?? 0;
    double finalNot = notlar[selectedDers]?[ogrenci]?['Final'] ?? 0;

    double average = (vize + odev + finalNot) / (vize > 0 || odev > 0 || finalNot > 0 ? 3 : 1);

    return SizedBox(
      width: 80,
      child: Text(
        average.toStringAsFixed(2),
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}

