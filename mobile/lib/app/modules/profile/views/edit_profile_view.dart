// import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/api/api.dart';
import '../../../core/services/storage_service.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text(
          "Edit Profil",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              //========================
              // FOTO PROFIL
              //========================
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  InkWell(
                    onTap: _showPhotoMenu,
                    borderRadius: BorderRadius.circular(100),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.blue, width: 3),
                      ),

                      child: CircleAvatar(
                        radius: 55,
                        backgroundColor: const Color(0xffE8F2FF),

                        backgroundImage: controller.selectedImage.value != null
                            ? FileImage(controller.selectedImage.value!)
                                  as ImageProvider
                            : StorageService.userPhoto.isNotEmpty
                            ? NetworkImage(
                                "${Api.baseUrl}/uploads/profile/${StorageService.userPhoto}?t=${DateTime.now().millisecondsSinceEpoch}",
                              )
                            : null,

                        child:
                            controller.selectedImage.value == null &&
                                StorageService.userPhoto.isEmpty
                            ? const Icon(
                                Icons.person,
                                size: 60,
                                color: Colors.blue,
                              )
                            : null,
                      ),
                    ),
                  ),

                  InkWell(
                    onTap: _showPhotoMenu,

                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const Text(
                "Ketuk ikon kamera untuk mengganti foto profil",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),

              const SizedBox(height: 35),

              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [
                      _buildField(
                        label: "Nama Lengkap",
                        icon: Icons.person_outline,
                        controller: controller.nameController,
                      ),

                      const SizedBox(height: 20),

                      _buildField(
                        label: "Email",
                        icon: Icons.email_outlined,
                        controller: controller.emailController,
                        enabled: false,
                      ),

                      const SizedBox(height: 20),

                      _buildField(
                        label: "Nomor Telepon",
                        icon: Icons.phone_outlined,
                        controller: controller.phoneController,
                        keyboardType: TextInputType.phone,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: controller.saveProfile,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  child: controller.isLoading.value
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : const Text(
                          "Simpan Perubahan",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  void _showPhotoMenu() {
    Get.bottomSheet(
      SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: Wrap(
            children: [
              const ListTile(
                title: Center(
                  child: Text(
                    "Foto Profil",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
              ),

              const Divider(),

              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("Pilih dari Galeri"),
                onTap: () {
                  Get.back();
                  controller.pickImage();
                },
              ),

              if (StorageService.userPhoto.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.delete, color: Colors.red),
                  title: const Text(
                    "Hapus Foto",
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Get.back();
                    controller.deletePhoto();
                  },
                ),

              ListTile(
                leading: const Icon(Icons.close),
                title: const Text("Batal"),
                onTap: () => Get.back(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    bool enabled = true,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,
          enabled: enabled,
          keyboardType: keyboardType,

          decoration: InputDecoration(
            prefixIcon: Icon(icon),

            filled: true,
            fillColor: enabled ? Colors.grey.shade100 : Colors.grey.shade200,

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.blue, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
