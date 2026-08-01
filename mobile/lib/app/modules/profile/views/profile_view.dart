import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/api/api.dart';
import '../../../routes/app_routes.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: const Text(
          "Profil Saya",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),

      body: Obx(
        () => SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              //-----------------------------------
              // HEADER
              //-----------------------------------
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: const LinearGradient(
                    colors: [Color(0xff2196F3), Color(0xff1565C0)],
                  ),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.white,
                      backgroundImage: controller.userPhoto.value.isNotEmpty
                          ? NetworkImage(
                              "${Api.baseUrl}/uploads/profile/${controller.userPhoto.value}?t=${DateTime.now().millisecondsSinceEpoch}",
                            )
                          : null,
                      child: controller.userPhoto.value.isEmpty
                          ? const Icon(
                              Icons.person,
                              size: 55,
                              color: Colors.blue,
                            )
                          : null,
                    ),

                    const SizedBox(height: 15),

                    Text(
                      controller.userName.value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      controller.userEmail.value,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.toNamed(AppRoutes.editProfile);
                        },
                        icon: const Icon(Icons.edit),
                        label: const Text("Edit Profil"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.blue,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              //-----------------------------------
              // MENU
              //-----------------------------------
              _menuTile(
                icon: Icons.location_on_outlined,
                title: "Alamat Saya",
                onTap: () {
                  Get.toNamed(AppRoutes.address);
                },
              ),

              _menuTile(
                icon: Icons.lock_outline,
                title: "Ubah Password",
                onTap: () {
                  Get.toNamed(AppRoutes.changePassword);
                },
              ),

              _menuTile(
                icon: Icons.help_outline,
                title: "Bantuan",
                onTap: () {
                  Get.toNamed(AppRoutes.help);
                },
              ),

              _menuTile(
                icon: Icons.info_outline,
                title: "Tentang Aplikasi",
                onTap: () {
                  Get.toNamed(AppRoutes.about);
                },
              ),

              const SizedBox(height: 10),

              _menuTile(
                icon: Icons.logout,
                title: "Logout",
                color: Colors.red,
                onTap: () {
                  Get.defaultDialog(
                    title: "Logout",
                    middleText: "Apakah Anda yakin ingin keluar?",
                    textCancel: "Batal",
                    textConfirm: "Logout",
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                      Get.back();
                      controller.logout();
                    },
                  );
                },
              ),

              const SizedBox(height: 35),

              const Text(
                "Electronic Store",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 5),

              const Text("Versi 1.0.0", style: TextStyle(color: Colors.grey)),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color color = Colors.black,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,

        leading: CircleAvatar(
          radius: 20,
          backgroundColor: color == Colors.red
              ? Colors.red.shade50
              : Colors.blue.shade50,
          child: Icon(icon, color: color),
        ),

        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.w600, color: color),
        ),

        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
