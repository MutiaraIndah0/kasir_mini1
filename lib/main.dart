//Pertemuan 8
import 'models/exceptions.dart';
import 'models/models.dart';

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

void main(){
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

}






