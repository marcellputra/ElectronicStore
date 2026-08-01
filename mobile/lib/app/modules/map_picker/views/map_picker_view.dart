import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../controllers/map_picker_controller.dart';

class MapPickerView extends GetView<MapPickerController> {
  const MapPickerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pilih Lokasi")),

      body: Obx(
        () => Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: controller.currentPosition.value,
                zoom: 16,
              ),

              onMapCreated: (GoogleMapController mapController) {
                controller.mapController = mapController;
              },

              onCameraMove: (CameraPosition position) {
                controller.selectedPosition.value = position.target;
              },

              onCameraIdle: () {
                controller.getAddressFromLatLng();
              },
            ),

            const Center(
              child: Icon(Icons.location_pin, color: Colors.red, size: 50),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 20,
              child: Obx(
                () => Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 6),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Alamat Dipilih",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        controller.selectedAddress.value.isEmpty
                            ? "Mencari alamat..."
                            : controller.selectedAddress.value,
                      ),

                      const SizedBox(height: 16),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: controller.useSelectedLocation,
                          child: const Text("Gunakan Lokasi Ini"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
