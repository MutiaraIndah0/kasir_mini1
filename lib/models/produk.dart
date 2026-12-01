import'exceptions.dart';
import 'models.dart';
//minggu ke 2
/*class Produk{
  final String kode;
  String nama;
  String kategori;
  double harga;
  int stok;
  bool tersedia;

  Produk(this.kode, this.nama, this.kategori, this.harga, this.stok): tersedia = stok > 0;
  Produk.baru(String kode, String nama, String kategori, double harga): this(kode, nama, kategori, harga, 0);

  Produk.restok(
    String kode,
    String nama,
    String kategori,
    double harga,
    int stokAwal,):this (kode,nama,kategori,harga,stokAwal);

  //minggu ke 3
  String tampilkanInfo(String prefix) => '$prefix$nama - Rp${harga.toStringAsFixed(0)}';
  void tambahStok(int jumlah, [String? catatan]) {
    stok += jumlah;
    tersedia = stok > 0;
    if (catatan != null) print('Catatan restok: $catatan');
  }
  void aturDiskon({required double persen, String? alasan}) {
    final potongan = harga * persen / 100;
    harga -= potongan;
    print('Diskon $persen% diterapkan${alasan != null ? ' ($alasan)' : ''}');
  }
  String cetakStruk({bool includeDiskon = false}) {
    final buffer = StringBuffer()
      ..writeln('$nama ($kategori)')..writeln(
          'Harga: Rp${harga.toStringAsFixed(0)}')..writeln(
          'Stok tersisa: $stok');
    return buffer.toString();
  }
}*/

//pertemuan ke 5
abstract class Produk {
  final String kode;
  String nama;
  String kategori;
  double _harga; // private: tidak bisa diakses produk.harga = -5000 dari luar
  int _stok;
  bool tersedia;
  //pertemuan 10
  String? catatan;
  DateTime? waktuRestockTerakhir;

  Produk(this.kode, this.nama, this.kategori, this._harga, this._stok): tersedia = _stok > 0;
  Produk.baru(String kode, String nama, String kategori, double harga): this(kode, nama, kategori, harga, 0);
  Produk.restok(String kode, String nama, String kategori, double harga, int stokAwal): this(kode, nama, kategori, harga, stokAwal);

// Getter: cara BACA _harga dari luar class.
  double get harga => _harga;

// Setter: cara UBAH _harga dari luar class, sekaligus tempat validasi.
  set harga(double nilai) {
    if (nilai < 0) throw ArgumentError('Harga tidak boleh negatif');
    _harga = nilai;
  }
  int get stok => _stok;
  String tampilkanInfo(String prefix) => '$prefix$nama - Rp${harga.toStringAsFixed(0)}';
  //pertemuan 10
  void tambahStok(int jumlah, [String? catatan]) {
    _stok += jumlah;
    tersedia = _stok > 0;
    waktuRestockTerakhir = DateTime.now();
    if (catatan != null) this.catatan = catatan;
    if (catatan != null) print('Catatan restok: $catatan');
  }
  void aturDiskon({required double persen, String? alasan}) {
    final potongan = _harga * persen / 100;
    _harga -= potongan;
    print('Diskon $persen% diterapkan${alasan != null ? ' ($alasan)' : ''}');
  }
  String cetakStruk({bool includeDiskon = false}) {
    final buffer = StringBuffer()
      ..writeln('$nama ($kategori)')..writeln(
          'Harga: Rp${harga.toStringAsFixed(0)}')..writeln(
          'Stok tersisa: $stok');
    return buffer.toString();
  }




  //miggu ke 7
  //double hitungPajak(); //harus diimplemnt
  @override
  double hitungPajak(){
    return harga * 0.10;
  }//harus diimplemnt

//pertemuan 10
  void kurangiStok(int jumlah)  {
    if(jumlah > _stok) {
      throw StokTidakCukupException(
        'Stok $nama tidak cukup (tersedia: $_stok, diminta: $jumlah)',
      );
    }
    _stok -=jumlah;
    tersedia =_stok > 0;
  }

}

