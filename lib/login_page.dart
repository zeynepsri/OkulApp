import 'package:flutter/material.dart';
import 'student.dart';
import 'teacher.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height; //Kullanılacak Cihazın Uzunluğu
    final TextEditingController _usernameController = TextEditingController();
    final TextEditingController _passwordController = TextEditingController();
    return Scaffold(
      backgroundColor: Colors.indigo[400],
      body: Center(
        child: Column(
          children: [
            Container(
              height: height * (0.25), //Görselin Ekrana Tam Yerleştirilmesi
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/images/topImage.png"), //Ekranda Üstte Görünecek Görsel
                ),
              ),
            ),
            Text(
              "Öğrenci ve Öğretmen\nBilgilendirme Sistemi",
              textAlign: TextAlign.center, // Metni ortalamak için
              style: TextStyle( //Yazı Stili Ayarlamaları
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 30), // Boşluk
            // Kullanıcı adı alanı
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: 'Kullanıcı Adı',
                  labelStyle: TextStyle(color: Colors.white),
                  filled: true,
                  fillColor: Colors.indigo[300],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 20), // Alanlar arasında boşluk
            // Şifre alanı
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: TextField(
                controller: _passwordController,
                obscureText: true, // Şifreyi gizlemek için
                decoration: InputDecoration(
                  labelText: 'Şifre',
                  labelStyle: TextStyle(color: Colors.white),
                  filled: true,
                  fillColor: Colors.indigo[300],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 30), //  boşluk
            // Giriş Yap butonu
            ElevatedButton(
              onPressed: () {
                //Kullanıcı Adı ve Şifrenin Daha Sonra Kontrol Edilebilmesi İçin Stringe Aldık
                String username = _usernameController.text;
                String password = _passwordController.text;
                // Kullanıcı Adı ve Şifre Kontrolü
                if (username.toLowerCase() == 'öğrenci' || username.toLowerCase() == 'ogrenci') {
                  if(password== 'obs' ){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => StudentPage()),
                    );
                  } else if(password == ''){ //Şifre Girilmemişse
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Şifre Giriniz')),
                    );
                  }
                  else { //Şifre Yanlışsa
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Şifre Hatalı')),
                    );
                  }
                } else if (username.toLowerCase() == 'öğretmen' || username.toLowerCase() == 'ogretmen') {
                  if(password== 'ogrt' ){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => TeacherPage()),
                    );
                  }
                  else if(password == ''){ //Şifre Girilmemişse
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Şifre Giriniz')),
                    );
                  }
                  else { //Şifre Yanlışsa
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Girilen Şifre Hatalı')),
                    );
                  }
                }  else {
                  // Geçersiz kullanıcı adı mesajı
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Geçersiz kullanıcı adı')),
                  );
                }
              },
              style: ElevatedButton.styleFrom( //Buton Şekliyle İlgili Ayarlamalar
                foregroundColor: Colors.indigo[400],
                backgroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text( //Buton Üzerindeki Yazı Ayarlamaları
                'Giriş Yap',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
