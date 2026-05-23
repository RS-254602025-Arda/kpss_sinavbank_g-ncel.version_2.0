import 'package:flutter/material.dart';

void main() {
  // Uygulamamın temel yaşam döngüsünü başlatmak için giriş noktası olarak main fonksiyonunu kullandım.
  // Uygulamanın en tepesine MyApp widget'ını yerleştirerek iskeleti kurdum.
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // MaterialApp, uygulamanın genel teması ve rota yönetimi için olmazsa olmaz bir yapı.
    // Başlık ve varsayılan ana sayfa (home) tanımlamalarını burada yaparak temel ayarları tamamladım.
    return MaterialApp(title: 'KPSS Sayac', home: AnaSayfa());
  }
}

// Stateful widget kullanarak uygulama içindeki değişkenlerin (puan, indeks vb.)
// anlık olarak arayüze yansımasını (güncellenmesini) sağladım.
class AnaSayfa extends StatefulWidget {
  @override
  _AnaSayfaState createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  // Puan verisini tuttum. Bu veriyi daha sonra bir butona bağlayarak
  // setState içerisinde güncellenebilir hale getirdim.
  int puan = 78;

  // Motivasyon sözlerimi bir Liste (List) yapısında sakladım.
  // Listeyi indeks bazlı erişime uygun olduğu için seçtim.
  List<String> sozler = [
    "Çalışmalarınız meyvesini verecek",
    "Her soru bir yatırım.",
    "Sınav bank senin yanında hedefine odaklan.",
    "Özgürlüğüne az kaldı.",
    "Azim+çalışma=mutluluk",
  ];

  // Sözler listesinden o an hangi sözün gösterileceğini belirleyen
  // indis tutucumu (sozIndex) burada tanımladım.
  int sozIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Sayfanın genel iskeletini oluşturmak için Scaffold'ı seçtim.
    // Arka planı koyu indigo rengine boyadım, çünkü arayüzdeki beyaz içeriklerin
    // daha görünür ve estetik durmasını istedim.
    return Scaffold(
      // backgroundColor: Tüm sayfanın arka planını boyayarak alttaki beyazlığı giderdik.
      backgroundColor: Colors.indigo,

      // Sayfa içeriğini tek bir dikey sütun (Column) içine sığdırdım.
      body: Column(
        children: [
          // Üst taraftaki kaydırılabilir içerik alanı.
          // Sayfanın ana içeriğini ekranın geri kalanına yaymak için Expanded kullandım.
          // İçerik uzun olduğunda kaydırma yapabilmek için SingleChildScrollView kullandım
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16.0), // Dış boşluklar
                //Tüm çocukları yatayda esneterek tam ekran genişliği elde etmek için
                // crossAxisAlignment.stretch özelliğini kullandım.
                child: Column(
                  // crossAxisAlignment.stretch: Tüm çocukları yatay eksende tam genişliğe yayar
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Arayüzün en tepesine biraz boşluk ekleyerek "güvenli bölge"
                    // görüntüsü oluşturmak için SizedBox kullandım.
                    SizedBox(height: 15),
                    // --- 1. SATIR: BAŞLIK VE PUAN KUTUSU ---
                    // Row kullanarak başlığı sola, puan kutusunu sağa yasladım.
                    // MainAxisAlignment.spaceBetween ile elemanları iki uca yasladım.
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
                        // Puan gösterimi için bir Container kullandım.
                        // Arka planı şeffaf (withOpacity) yaparak modern bir tasarım hedefledim.
                        // Köşeleri yuvarlatarak daha estetik bir kapsayıcı oluşturmaya çalıştım.
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(
                              0.2,
                            ), // Şeffaf arka plan
                            borderRadius: BorderRadius.circular(20), //
                          ),
                          child: Row(
                            children: [
                              // Yıldız ikonu ile puan görselini destekledim.
                              Icon(Icons.stars, color: Colors.yellow, size: 20),
                              SizedBox(width: 5),
                              // String Interpolation ile 'puan' değişkenini metin içine yerleştirdim. //($)
                              Text(
                                '$puan',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 8),
                              // Buton mantığını burada kurdum. Container içinde IconButton kullanarak
                              // butonun şeklini ve boyutunu tam kontrolüm altına aldım.
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.3),
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: BoxConstraints(),
                                  icon: Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 16,
                                  ), // Puanı artırdım ve arayüzü güncelledim.
                                  onPressed: () {
                                    setState(() {
                                      puan++;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    // --- 2. SATIR: HEDEF BELİRLEME KUTUSU  ---
                    // Hedef belirleme alanı için sabit bir Container yapısı kurdum.
                    // Center ile yazıyı tam ortaladım.
                    Container(
                      padding: EdgeInsets.all(12),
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

                    SizedBox(height: 15),

                    // --- 3. SATIR: SAYAÇ VE MOTİVASYON BÖLÜMÜ ---
                    // Zaman sayacı ve motivasyon sözlerinin olduğu ana blok.
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          // Tarih satırını hizalamak için Row
                          //MainAxisAlignment.spaceBetween kullandım.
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

                          SizedBox(height: 10),

                          // --- Zaman Sayacı Kopyala-Yapıştır Bloğu ---
                          // Gün, saat, dakika ve saniye kutularının hepsinde aynı mantığı
                          // kopyala-yapıştır ile oluşturdum.
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // GÜN KUTUSU
                              // Her bir zaman birimi için Column ve Container yapısını kopyaladım.
                              // Sadece Text içeriklerini değiştirdim.
                              Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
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
                              // SAAT KUTUSU
                              // ... (Diğer zaman dilimleri için de aynı mantık uygulandı)
                              Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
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
                              // DAKİKA KUTUSU
                              Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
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
                              // SANİYE KUTUSU
                              Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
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

                          SizedBox(height: 10),

                          // --- Motivasyon Değiştirme Bölümü ---
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black12,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              children: [
                                ElevatedButton(
                                  // Sözleri döndürmek için (sozIndex + 1) % uzunluk formülünü kullandım.
                                  // setState ile söz değiştiğinde ekrana yansımasını sağladım.
                                  onPressed: () {
                                    setState(() {
                                      sozIndex = (sozIndex + 1) % sozler.length;
                                    });
                                  },
                                  child: Text(
                                    'Değiştir',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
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

                    SizedBox(height: 15),

                    // --- 4. SATIR: YAZIM YANLIŞLARI VE TARİHLERİ BİL BUTONLARI ---
                    // 'Yazım Yanlışları' ve 'Tarihleri Bil' butonlarını yan yana koymak için
                    // Row içerisinde iki adet Expanded widget kullandım.
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              print(
                                "Yazım Yanlışları tıklandı!",
                              ); // Konsol testi (Hafta 9)
                            },
                            icon: Icon(Icons.spellcheck, size: 20),
                            label: Text(
                              'Yazım Yanlışları',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),

                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              print("Tarihleri Bil tıklandı!");
                            },
                            icon: Icon(Icons.hourglass_empty, size: 20),
                            label: Text(
                              'Tarihleri Bil',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    // --- 5. SATIR: HARİTADAN ÖĞREN KARTI ---
                    // Görseli vurgulamak ve modern bir "Kart" görünümü oluşturmak için
                    // Container'ı lacivert tonda şeffaf bir arka planla dekore ettim.
                    // Kopyala-yapıştır yöntemini burada kullanarak 'Düello' kartı için de aynısını uyguladım.
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade900.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.public, color: Colors.white, size: 30),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Haritadan Öğren',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Haritaları eğlenerek öğren.',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          Spacer(), // İçeriği sağa itmek için esnek alan kullandım.
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'YENİ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 10),

                    // --- 6. SATIR: DÜELLO KARTI ---
                    // İçeriği sağa itmek için esnek alan kullandım.
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade900.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.bolt, color: Colors.white, size: 30),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Düello',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Rakiplerinle Yarış',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'YENİ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 15),

                    // --- 7. SATIR: MENÜ KARTLARI ---
                    // Menü kartları için kopyala-yapıştır yöntemini kullandım.
                    // Her bir satırda Row içinde iki adet Expanded Container kullandım.
                    // Bu sayede kartlar ekran genişliğine eşit dağıldı.

                    // MENÜ SATIR 1
                    Row(
                      children: [
                        // Dersler Kartı
                        Expanded(
                          child: Container(
                            height: 85, // Optimize yükseklik (Hafta 6)
                            decoration: BoxDecoration(
                              color: Colors.blueGrey,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.book, color: Colors.white, size: 28),
                                SizedBox(height: 8),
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
                        SizedBox(width: 10),
                        // İstatistikler Kartı
                        Expanded(
                          child: Container(
                            height: 85,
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
                                  size: 28,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'İstatistikler',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),

                                // (Aynı kopyala-yapıştır mantığı diğer menü satırları için de geçerlidir.)
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    // MENÜ SATIR 2
                    Row(
                      children: [
                        // Günlük Görevler Kartı
                        Expanded(
                          child: Container(
                            height: 85,
                            decoration: BoxDecoration(
                              color: Colors.blueGrey,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.task_alt,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Günlük Görevler',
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
                        // Pomodoro Kartı
                        Expanded(
                          child: Container(
                            height: 85,
                            decoration: BoxDecoration(
                              color: Colors.blueGrey,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.timer,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Süre Hesaplama',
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

                    // MENÜ SATIR 3
                    Row(
                      children: [
                        // Puan Hesaplama Kartı
                        Expanded(
                          child: Container(
                            height: 85,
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
                                  size: 28,
                                ),
                                SizedBox(height: 8),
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
                        // Tüm Notlarım Kartı
                        Expanded(
                          child: Container(
                            height: 85,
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
                                  size: 28,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Tüm Notlarım',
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

          // --- ALT NAVİGASYON BARI  Container Tasarımı ---
          // Column'un en altında durur ve SingleChildScrollView dışında kaldığı için ekranda sabitlenir
          Container(
            margin: EdgeInsets.all(12), // Dış boşluklar
            padding: EdgeInsets.symmetric(vertical: 10), // İç boşluklar
            decoration: BoxDecoration(
              color: Colors.indigoAccent.withOpacity(
                0.9,
              ), // Koyu mavi-indigo ton bütünlük için gerekliydi
              borderRadius: BorderRadius.circular(
                30,
              ), // Tam oval kenar yumuşatması kullandım
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceAround, // Elemanları dengeli şekilde dağıttm
              children: [
                Column(
                  mainAxisSize:
                      MainAxisSize.min, // Sütun boyutunu içerik kadar tutar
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
        ],
      ),
    );
  }
}


            