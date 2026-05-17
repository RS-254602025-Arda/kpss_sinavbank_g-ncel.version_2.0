import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Burada MaterialApp kullandım çünkü uygulamanın temel rotalarını, yazı tiplerini
    // ve o meşhur 'debug' yazısını tek bir yerden kontrol etmek en mantıklısıydı.
    return MaterialApp(
      debugShowCheckedModeBanner:
          false, // Ekranın köşesinde o kalabalık yapan kırmızı bandı sildim, daha profesyonel duruyor.
      title: 'KPSS Sayac',
      home: AnaSayfa(),
    );
  }
}

// Burada StatefulWidget tercih ettim çünkü uygulama içinde puan artırma veya söz değiştirme
// gibi "durum" değişiklikleri olacak. Stateless kullansaydım ekranı asla yenileyemezdik.
class AnaSayfa extends StatefulWidget {
  @override
  _AnaSayfaState createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  // Puan değerini burada tutuyorum ki kullanıcı artıya bastığında üzerine ekleyebilelim.
  int puan = 50;

  // Motivasyon sözlerini bir liste içine topladım. Çünkü her seferinde farklı bir söze
  // tek bir indeks numarasıyla (sozIndex) ulaşmak işimi çok kolaylaştırıyor
  List<String> sozler = [
    "Çalışmalarınız meyvesini verecek",
    "Her soru bir yatırım.",
    "Sınav bank senin yanında hedefine odaklan.",
    "Özgürlüğüne az kaldı.",
    "Azim+çalışma=mutluluk",
  ];

  // Listede hangi sözün gösterileceğini bu tam sayı değişkeniyle takip ediyorum
  int sozIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Bu 'genislik' değişkeni çok önemli. Ekran genişliğini alıp aşağıda kutuların
    // boyutlarını buna göre ayarladım ki küçük telefonlarda da büyüklerde de görüntü bozulmasın.
    double genislik = MediaQuery.of(context).size.width;

    return Scaffold(
      // Arka plan rengini indigo seçtim, hem gözü yormuyor hem de yapacağım clone için koyu renkler daha uygun görünüş olarak
      backgroundColor: Colors.indigo,

      body: Container(
        color: Colors.indigo,
        // İçerik ekranın altına taşarsa kullanıcı rahatça kaydırabilsin diye SingleChildScrollView kullandım.
        // Bunu koymasaydım, klavye açıldığında veya küçük ekranlarda 'pixel overflow' hatası alırdık.
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              children: [
                SizedBox(
                  height: 30,
                ), // Üstten biraz nefes payı bıraktım, içerikler en tepeye yapışmasın diye.
                //  1. <<< SATIR: ANA BAŞLIK VE PUAN KUTUSU >>>
                // Başlık ile puan kutusunu ekranın iki ucuna yaslamak için 'spaceBetween' kullandım.
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'KPSS SınavBank',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        // Arka planı tamamen beyaz yapmak yerine hafif şeffaf bıraktım ki alttaki indigo ile uyumlu olsun ve modern dursun
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.stars, color: Colors.yellow, size: 20),
                          SizedBox(width: 5),
                          Text(
                            '$puan', // Değişkenimizi buraya gömdük, değiştikçe burası da güncellenecek
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8),
                          // Puanı artırmak için bir buton lazımdı ben de GestureDetector kullanarak
                          // basit bir ikona tıklanabilirlik özelliği kazandırdım.
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                // setState burada Fluttera puan değişti ekranı baştan çiz diyor.
                                puan++;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 25),

                // 2. SATIR: HEDEF BELİRLEME BUTONU
                // Kullanıcının ilk bakışta göreceği büyük bir buton alanı oluşturdum
                Container(
                  width:
                      genislik *
                      0.9, // Buton genişliğini ekranın %90'ına sabitledimki kenarlardan taşmasın
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: Text(
                      'Hedefini Belirlemek Icin Tikla',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // 3. SATIR: SAYAÇ BÖLÜMÜ
                // Bu büyük kartın içinde hem kalan süreyi hem de motivasyon kısmını topladım.
                Container(
                  width: genislik * 0.9,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'KPSS\'ye Kalan Süre',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Text(
                              '6 Eylül 2026',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      // Burada 4 tane zaman kutusunu yan yana dizdim. Her biri için ayrı 'Column' kullandım.
                      // Neden? Çünkü üstte sayı, altta ise birim (Gün, Saat vb.) düzgünce alt alta dursun istedim
                      //bu sayaçları text yaptım çünkü anlık işleyen saniye dakika vs vb için timer kullanmam gerekiyor.
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.indigoAccent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '147',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'GUN',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.indigoAccent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '04',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'SAAT',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.indigoAccent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '17',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'DAKIKA',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.indigoAccent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '13',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'SANIYE',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      // Motivasyon sözünü değiştirdiğimiz kısım burası. Butona basınca listede bir sonraki elemana geçiyoruz.
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                shape: StadiumBorder(),
                              ),
                              onPressed: () {
                                setState(() {
                                  // Mod operatörü (%) kullandım, çünkü listenin sonuna gelince
                                  // program hata vermesin, otomatik olarak en başa (0'a) dönsün istiyorum.
                                  sozIndex = (sozIndex + 1) % sozler.length;
                                });
                              },
                              child: Text(
                                "Değiştir",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              // Expanded sayesinde yazı ne kadar uzun olursa olsun diğer elemanları ekrandan kovmuyor.
                              child: Text(
                                sozler[sozIndex],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 12,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 25),

                // < < < 4. SATIR: MENÜ KARTLARI  > > > >
                // Burada her satırda iki kart var. Expanded kullanarak ekranı tam ortadan ikiye böldüm
                // Bu sayede telefonun ekranı ne kadar geniş olursa olsun kartlar hep yan yana ve eşit boyda kalacak
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.blueGrey,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.book, color: Colors.white, size: 30),
                            SizedBox(height: 10),
                            Text(
                              'Dersler',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ), // İki kart arasına nefes alacak bir boşluk bıraktım  göz kararı
                    Expanded(
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.blueGrey,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.bar_chart,
                              color: Colors.white,
                              size: 30,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Istatistikler',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),

                // Menü kartlarının ikinci sırası. Aynı yapıyı burada da devam ettirdim
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.blueGrey,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.task_alt, color: Colors.white, size: 30),
                            SizedBox(height: 10),
                            Text(
                              'Gunluk Gorevler',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.blueGrey,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.timer, color: Colors.white, size: 30),
                            SizedBox(height: 10),
                            Text(
                              'Pomodoro',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),

                // Menü kartlarının son sırası. Tasarımda sürekliliği bozmamak için yine Container ve Expanded kullandım
                // tam mantığını oturtamadığımız kodları kullanıp hata yapmaktansa bildiğimiz yoldan devam ederiz
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.blueGrey,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.calculate,
                              color: Colors.white,
                              size: 30,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Puan Hesaplama',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.blueGrey,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.edit_note,
                              color: Colors.white,
                              size: 30,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Tum Notlarim',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),

      // --- ALT NAVİGASYON BARI ---
      // Scaffold'ın kendi barını kullanmak yerine Container ile kendi barımı tasarladım.
      // Bu sayede ona 'margin' vererek ekranın kenarlarından havada duruyormuş gibi bir efekt verebildim.
      bottomNavigationBar: Container(
        margin: EdgeInsets.all(12),
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.indigoAccent.withOpacity(0.9),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Her bir menü öğesini bir Column içine koydum ki ikon üstte metin altta kalsın.
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.home, color: Colors.white, size: 28),
                SizedBox(height: 4),
                Text(
                  'Ana Sayfa',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.menu_book, color: Colors.white, size: 28),
                SizedBox(height: 4),
                Text(
                  'Dersler',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.bar_chart, color: Colors.white, size: 28),
                SizedBox(height: 4),
                Text(
                  'İstatistik',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.settings, color: Colors.white, size: 28),
                SizedBox(height: 4),
                Text(
                  'Ayarlar',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
