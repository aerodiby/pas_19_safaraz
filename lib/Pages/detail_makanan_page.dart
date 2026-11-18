import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_19_safaraz/Controllers/detail_makanan_controller.dart';

class DetailMakananPage extends StatelessWidget {
  DetailMakananPage({super.key});

  final makanan = Get.put(DetailMakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Makanan")),
      body: Container(
        width: double.infinity,
        margin: EdgeInsets.all(25),
        child: Card(
          elevation: 100,
          child: Column(
            children: [
              Text(
                makanan.makanan.namaMakanan,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              SizedBox(
                child: Image.network(
                  makanan.makanan.imageUrl,
                  height: 200,
                  fit: BoxFit.cover,
                  width: 200,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Rp. " + makanan.makanan.hargaMakanan.toString(),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Container(
                margin: EdgeInsets.all(15),
                child: Text(
                  makanan.makanan.deskripsi,
                  style: TextStyle(fontSize: 12),
                  textAlign: TextAlign.justify,
                ),
              ),
              ElevatedButton(onPressed: (){makanan.tambah();}, child: Text("tambah")),
              ElevatedButton(onPressed: (){makanan.bayar(makanan.jumlah.toInt());}, child: Text("Pesan")),
              Text(
                "SubTotal : " +
                    makanan.makanan.hargaMakanan.toString() +
                    "*" +
                    makanan.jumlah.toString(),
              ),
              Text(
                "PPN : " + makanan.makanan.hargaMakanan.toString() + "* 0.05",
              ),
              Text(
                "Total Bayar : " +
                    makanan.subTotal.toString() +
                    "*" + makanan.ppn.toString(),
              ),
              Text(
                "SubTotal : " + makanan.subTotal.toString(),
              ),
              Text(
                "PPN : " + makanan.ppn.toString(),
              ),
              Text(
                "Total Bayar : " + makanan.total.toString(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
