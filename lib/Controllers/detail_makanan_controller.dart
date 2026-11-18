import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:pas_19_safaraz/Components/custom_textfiled.dart';
import 'package:pas_19_safaraz/Models/makanan_model.dart';

class DetailMakananController extends GetxController {
  late MakananModel makanan;
  var jumlah = 0.0;
  var subTotal = 0.0;
  var ppn = 0.0;
  var total = 0.0;
  var index = 0;

  final RxList<MakananModel> daftarPesanan = <MakananModel>[].obs;
  @override
  void onInit() {
    super.onInit();
    final argument = Get.arguments;
    makanan = argument["makanan"];
  }

  void tambah() {
    index += 1;
  }

  void bayar(int index) {
    jumlah = 1 + index.toDouble();
    subTotal = makanan.hargaMakanan * jumlah;
    ppn = subTotal * 0.05;
    total = subTotal + ppn;
  }
}
