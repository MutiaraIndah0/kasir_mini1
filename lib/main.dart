//Pertemuan 8
//import 'models/exceptions.dart';
//import 'models/models.dart';

// minggu ke 1
/*import 'package:kasir_mini1/models/transaksi.dart';

import 'models/produk.dart';
import 'models/produk_makanan.dart';
import 'models/produk_minuman.dart' show ProdukMinuman;*/

/*void main(){
  String namaProduk = 'Nasi Goreng';
  String kategori = 'Makanan Berat';
  double harga = 15000;
  int stok = 20;
  bool tersedia = stok > 0;


  print('Nama: $namaProduk');
  print('Kategori: $kategori');
  print('Harga : $harga');
  print('Stok: $stok');
  print('Tersedia: $tersedia');
  }*/


  //minggu ke 2

/*void main(){
  final nasiGoreng = Produk.restok('MKN001', 'Nasi Goreng', 'Makanan Berat', 15000, 20);
  final esTeh = Produk.baru('MNM001', 'Es Teh Manis', 'Minuman Dingin', 5000);
  print('${nasiGoreng.nama}: stok ${nasiGoreng.stok}, tersedia:${nasiGoreng.tersedia}');
  print('${esTeh.nama}: stok ${esTeh.stok}, tersedia: ${esTeh.tersedia}');
}*/

//minggu ke 3

/*void main() {
  final nasiGoreng = Produk.restok('MKN001', 'Nasi Goreng', 'Makanan Berat', 15000, 20);
  print(nasiGoreng.tampilkanInfo('Menu: '));
  nasiGoreng.tambahStok(5, 'kiriman pagi');
  nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
  print(nasiGoreng.cetakStruk());

 */

  // minggu ke 4
/*
  final kategoriUnik = <String>{};
  kategoriUnik.add('Makanan Berat');
  kategoriUnik.add('Minuman Dingin');
  kategoriUnik.add('Makanan Berat'); // duplikat, akan diabaikan
  print(kategoriUnik); // hanya 2 elemen
*/
  /*//minggu ke 7
  void main() {
    final List<Produk> katalog = [
      ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10),
      ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 20),
    ];
// Loop yang SAMA, method yang SAMA namanya, tapi hasil BEDA per jenisproduk.
    for (final produk in katalog) {
    print('${produk.nama}: pajak Rp${produk.hitungPajak()}');
    }
  }*/

//pertemuan 10

/*void main(){
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 20);
  final keranjang = Keranjang()..tambah(produk, jumlah: 5);

  try {
    final transaksi = keranjang.checkout();
    print('Checkout berhasil: ${transaksi.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses checkout selesai diproses.');
  }
  print(produk.catatan ?? 'Belum ada catatan');
  print(produk.waktuRestockTerakhir);

}*/

// langkah 7 pertemuan 11-12
import 'package:flutter/material.dart';
import 'models/models.dart';
import 'models/screens/katalog_screen.dart';
import 'models/screens/keranjang_screen.dart';
import 'models/screens/riwayat_screen.dart';
import 'screens/katalog_screen.dart';
import 'screens/keranjang_screen.dart';
import 'screens/riwayat_screen.dart';
import 'services/katalog_service.dart';

void main() => runApp(const KasirKuMiniApp());

class KasirKuMiniApp extends StatelessWidget {
  const KasirKuMiniApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(home: const BerandaKasir());
}
class BerandaKasir extends StatefulWidget {
  const BerandaKasir({super.key});
  @override
  State<BerandaKasir> createState() => _BerandaKasirState();
}
class _BerandaKasirState extends State<BerandaKasir> {
  final KatalogService _katalogService = KatalogService();
  final Keranjang _keranjang = Keranjang();
  final List<Transaksi> _riwayat = [];
  int _tabTerpilih = 0;

  @override
  void initState() {
    super.initState();

    _katalogService.tambahProduk(ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 20));
    _katalogService.tambahProduk(ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 30));
  }

  @override
  Widget build(BuildContext context) {
    final layar = [
      KatalogScreen(katalogService: _katalogService, keranjang: _keranjang, onKeranjangBerubah: () => setState(() {})),
      KeranjangScreen(keranjang: _keranjang, onCheckoutBerhasil: (t) => setState(() => _riwayat.add(t))),
      RiwayatScreen(riwayat: _riwayat),
    ];
    return Scaffold(
      body: IndexedStack(index: _tabTerpilih, children: layar),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabTerpilih, onDestinationSelected: (i) => setState(() => _tabTerpilih = i), destinations: const [
          NavigationDestination(icon: Icon(Icons.storefront), label: 'Katalog'),
          NavigationDestination(icon: Icon(Icons.shopping_cart), label: 'Keranjang'),
          NavigationDestination(icon: Icon(Icons.history), label: 'Riwayat'),
        ],
      ),
    );
  }
}










