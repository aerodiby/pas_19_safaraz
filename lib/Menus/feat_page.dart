import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_19_safaraz/Controllers/feat_controller.dart';
import 'package:pas_19_safaraz/routes.dart';

class FeatPage extends StatelessWidget {
  FeatPage ({super.key});

final controller = Get.put(FeatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.all(10),
        child: Obx(
            () => ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: controller.listteamModel.value?.teams.length ?? 0,
              itemBuilder: (context, index) {
                final team = controller.listteamModel.value?.teams[index];
                return InkWell(
                  child: SizedBox(
                    width: 280,
                    child: Card(
                      child: ListTile(
                        title: Text(team?.strTeam ?? "Team Name"),
                        subtitle: Text((team?.strStadium ?? "Stadium")),
                        trailing: Icon(Icons.arrow_forward_ios),
                        leading: Image.network(
                          team?.strBadge ?? "",
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ),
    );
  }
}