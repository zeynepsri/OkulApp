import 'package:flutter/material.dart';
import 'notgirisi.dart';
import 'ogretmendersler.dart';
import 'iletisim.dart';
import 'takvim.dart';

class TeacherPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Öğretmen Bilgi Sistemi'),
        backgroundColor: Colors.indigo[400],
      ),
      body: Container(
        color: Colors.white,
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                padding: EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Görseli buraya ekliyoruz
                    Image.asset(
                      'assets/images/ogretmen.png', // Görselin yolu
                      width: 100, // Genişlik
                      height: 100, // Yükseklik
                      fit: BoxFit.cover, // Görselin yerleşimi
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Kullanıcı Adı: Demo Öğretmen',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.indigo[900],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Öğretim Görevlisi ID: 2255771133',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Colors.indigo[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20), // Boşluk eklemek için
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 2,
                children: [
                  _buildButton(context, 'Dersler', Icons.book),
                  _buildButton(context, 'Not Girişi', Icons.border_color_outlined),
                  _buildButton(context, 'Takvim', Icons.calendar_today),
                  _buildButton(context, 'Belge Talebi', Icons.file_copy),
                  _buildButton(context, 'Özgeçmiş', Icons.receipt_long),
                  _buildButton(context, 'İletişim', Icons.email_sharp),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildButton(BuildContext context, String title, IconData icon) {
    return ElevatedButton.icon(
      onPressed: () {
        if (title == 'Not Girişi') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NotGirmePage()),
          );
        } else if (title == 'Dersler') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DerslerPage()),
          );
        }
        else if (title == 'İletişim') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MailPage()),
          );
        }
        else if (title == 'Takvim') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TakvimPage()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title özelliği henüz eklenmedi!')),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.indigo,
        padding: EdgeInsets.symmetric(
            horizontal: 8, vertical: 10),
      ),
      icon: Icon(icon),
      label: Text(title),
    );
  }
}




