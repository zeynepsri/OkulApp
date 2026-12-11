import 'package:flutter/material.dart';

class MailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( //AppBar Görsel Ayarlamalar
        title: Text('İletişim' ,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.indigo ,
      ),
      body: Container(
        color: Colors.indigo[50],
        padding: EdgeInsets.all(16.0), // Sayfa Kenar Boşlukları
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gönderilecek Mail Adresi İçin Yazı Alanı
            TextField(
              decoration: InputDecoration(
                labelText: 'Mail Adresi',
                labelStyle: TextStyle(color: Colors.indigo),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.indigo, width: 2.0),
                ),
                prefixIcon: Icon(Icons.email, color: Colors.indigo),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 16.0),

            // Mail Başlığı için Yazı Alanı
            TextField(
              decoration: InputDecoration(
                labelText: 'Başlık',
                labelStyle: TextStyle(color: Colors.indigo),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.indigo, width: 2.0),
                ),
                prefixIcon: Icon(Icons.title, color: Colors.indigo),
              ),
            ),
            SizedBox(height: 16.0),

            // Mail İçeriği için Yazı Alanı
            TextField(
              decoration: InputDecoration(
                labelText: 'Mail İçeriği',
                labelStyle: TextStyle(color: Colors.indigo),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.indigo, width: 2.0),
                ),
                prefixIcon: Icon(Icons.message, color: Colors.indigo),
              ),
              maxLines: 5, // Metin Kutusunu Genişletir
              keyboardType: TextInputType.multiline,
            ),
            SizedBox(height: 16.0),

            // Gönder Butonu
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                },
                icon: Icon(Icons.send),
                label: Text('Gönder'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
