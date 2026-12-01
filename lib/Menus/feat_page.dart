import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_19_safaraz/Controllers/feat_controller.dart';

class FeatPage extends StatelessWidget {
  FeatPage({super.key});

  final controller = Get.put(FeatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E9),
      appBar: AppBar(
        title: const Text("Premier League Teams"),
        backgroundColor: const Color(0xFF4E342E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Colors.brown));
        }

        if (controller.listteamModel.value == null || 
            controller.listteamModel.value!.teams.isEmpty) {
          return const Center(child: Text("Tidak ada data.", style: TextStyle(color: Colors.brown)));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.listteamModel.value?.teams.length ?? 0,
          itemBuilder: (context, index) {
            final team = controller.listteamModel.value?.teams[index];
            
            String imageUrl = team?.strBadge ?? "";
            if (imageUrl.startsWith("http://")) {
              imageUrl = imageUrl.replaceAll("http://", "https://");
            }

            return Card(
              color: Colors.white,
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: Image.network(
                  imageUrl.isNotEmpty ? imageUrl : 'https://via.placeholder.com/50',
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                ),
                title: Text(team?.strTeam ?? "Team", style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E342E))),
                subtitle: Text(team?.strStadium ?? "Stadium", style: TextStyle(color: Colors.brown[600])),
                trailing: const Icon(Icons.sports_soccer, color: Colors.brown),
              ),
            );
          },
        );
      }),
    );
  }
}