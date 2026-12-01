import 'package:get/get.dart';
import 'package:pas_19_safaraz/Models/makanan_model.dart';

class HomeController extends GetxController {
  
  // Fungsi format Rupiah di dalam Controller
  String formatRupiah(double angka) {
    String hasil = angka.toInt().toString();
    hasil = hasil.replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
    return "Rp $hasil,00";
  }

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
}