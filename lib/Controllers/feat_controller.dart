import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_19_safaraz/Models/premier_league_model.dart';

class FeatController extends GetxController {
  var listteamModel = Rxn<PremierLeagueModel>();
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeams();
  }

  void fetchTeams() async {
    try {
      isLoading.value = true;
      final url = Uri.parse(
          "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        listteamModel.value = premierLeagueModelFromJson(response.body);
        print("Berhasil ambil data: ${listteamModel.value?.teams.length} tim");
      } else {
        Get.snackbar("Error", "Gagal memuat data: ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan: $e");
      print("Error koneksi API: $e");
    } finally {
      isLoading.value = false;
    }
  }
}