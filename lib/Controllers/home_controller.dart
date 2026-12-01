import 'package:get/get.dart';
import 'package:pas_19_safaraz/Models/makanan_model.dart';

class HomeController extends GetxController {
  
  String formatRupiah(double angka) {
    String hasil = angka.toInt().toString();
    hasil = hasil.replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
    return "Rp $hasil,00";
  }

  // --- DATA MAKANAN (Tetap sama) ---
  RxList<MakananModel> listMakanan = [
    MakananModel(
      namaMakanan: "Nasi Goreng Spesial",
      hargaMakanan: 25000,
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTlQQlRIwd0bChe0Ek7T1i6mJcvSUUYCHYwI6kqy6TprQ&s=10",
      deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
    ),
    MakananModel(
      namaMakanan: "Ayam Bakar Madu",
      hargaMakanan: 30000,
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLVQGaOJg4n1Ol3xA8TC57DYIa11X9E7Mhus5ByZXSjQ&s=10",
      deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
    ),
    MakananModel(
      namaMakanan: "Sate Ayam Madura",
      hargaMakanan: 28000,
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-9-ZBb3EUrl-W6hGto151fV2DK0BQQbJtxxZbMyxdnQ&s=10",
      deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
    ),
    MakananModel(
      namaMakanan: "Mie Ayam Bakso",
      hargaMakanan: 20000,
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR9MmbT_ObDlNg7hrzsc7MnW4NbfOwt_hgHCXLP2dxMbQ&s=10",
      deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
    ),
    MakananModel(
      namaMakanan: "Es Teh Manis Jumbo",
      hargaMakanan: 8000,
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRC909gLFFmX-51p_BopZrjbDwEjZyYv-yvBRVzHQ-aUw&s=10",
      deskripsi: "Minuman teh melati segar dengan gula asli dan es batu kristal.",
    ),
  ].obs;

  // --- SISTEM KERANJANG & MATEMATIKA ---
  
  // Menyimpan data { Makanan: Jumlah }
  RxMap<MakananModel, int> keranjang = <MakananModel, int>{}.obs;

  void tambahKeKeranjang(MakananModel makanan) {
    if (keranjang.containsKey(makanan)) {
      keranjang[makanan] = keranjang[makanan]! + 1;
    } else {
      keranjang[makanan] = 1;
    }
  }

  void kurangiDariKeranjang(MakananModel makanan) {
    if (keranjang.containsKey(makanan) && keranjang[makanan]! > 0) {
      keranjang[makanan] = keranjang[makanan]! - 1;
      if (keranjang[makanan] == 0) {
        keranjang.remove(makanan); // Hapus dari keranjang jika jumlahnya 0
      }
    }
  }

  // Menghitung Subtotal
  double get subTotal {
    double total = 0;
    keranjang.forEach((makanan, jumlah) {
      total += (makanan.hargaMakanan * jumlah);
    });
    return total;
  }

  // Menghitung PPN 5%
  double get ppn => subTotal * 0.05;

  // Menentukan Persentase Diskon berdasarkan Syarat Soal Matematika
  double get persenDiskon {
    if (subTotal == 0) return 0.0;
    if (subTotal < 500000) {
      return 0.03; // Diskon 3%
    } else if (subTotal >= 500000 && subTotal <= 1000000) {
      return 0.04; // Diskon 4%
    } else {
      return 0.05; // Diskon 5%
    }
  }

  // Mengambil String untuk UI (contoh: "3%")
  String get teksPersenDiskon => "${(persenDiskon * 100).toInt()}%";

  // Menghitung Nominal Diskon
  double get nominalDiskon => subTotal * persenDiskon;

  // Menghitung Total Akhir
  double get totalBayar => subTotal + ppn - nominalDiskon;
}