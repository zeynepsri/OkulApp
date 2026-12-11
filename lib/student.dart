import 'package:flutter/material.dart';
import 'package:okulapp/toDo.dart';
import 'ogrencidersler.dart';
import 'sinavlar.dart';
import 'iletisim.dart';
import 'toDo.dart';
import 'ogrencinotlar.dart';
import 'takvim.dart';

class StudentPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Öğrenci Bilgi Sistemi'),
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        color: Colors.white,
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Öğrencinin adı ve numarası kutu içinde
              Container(
              padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/images/ogrenci.png', // Görselin yolu
                      width: 100, // Genişlik
                      height: 100, // Yükseklik
                      fit: BoxFit.cover, // Görselin yerleşimi
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Öğrenci Adı: Demo Öğrenci',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.indigo[900],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Öğrenci Numarası: 000000',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Colors.indigo[600],
                      ),
                    ),
                    Text(
                      'Bölüm: Bilgisayar Mühendisliği',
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

            // Butonlar
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                // 3 sütun
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 2,
                // Buton boyutunu ayarlamak için
                children: [
                  _buildButton(context, 'Dersler', Icons.book),
                  _buildButton(context, 'Sınavlar', Icons.assignment),
                  _buildButton(context, 'To-Do List', Icons.checklist),
                  _buildButton(context, 'Notlar', Icons.school),
                  _buildButton(context, 'Takvim', Icons.calendar_today),
                  _buildButton(context, 'İletişim', Icons.contact_mail),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Buton oluşturma fonksiyonu
  Widget _buildButton(BuildContext context, String title, IconData icon) {
    return ElevatedButton.icon(
      onPressed: () {
        if (title == 'Dersler') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DerslerPage()),
          );
        }
        else if (title == 'To-Do List') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ToDoPage()),
          );
        }
          else if (title == 'Sınavlar') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SinavlarPage()),
            );
        }
        else if (title == 'İletişim') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MailPage()),
          );
        }
        else if (title == 'Notlar') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NotPage()),
          );
        }
        else if (title == 'Takvim') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TakvimPage()),
          );
        }
        else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title özelliği henüz eklenmedi!')),
          );
        }
      },
      icon: Icon(icon, size: 20), // İkon boyutunu ayarlayın
      label: Text(title),
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.indigo,
        padding: EdgeInsets.symmetric(
            horizontal: 8, vertical: 10), // Buton boyutu için
      ),
    );
  }
}
