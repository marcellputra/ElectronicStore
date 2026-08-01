import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../../address/controllers/address_controller.dart';

class MapPickerController extends GetxController {
  GoogleMapController? mapController;

  final AddressController addressController = Get.find();

  final currentPosition = const LatLng(-6.8698, 109.1402).obs;

  // Lokasi yang dipilih user
  final selectedPosition = const LatLng(-6.8698, 109.1402).obs;

  final selectedAddress = "".obs;

  @override
  void onInit() {
    super.onInit();
    getCurrentLocation();
  }

  Future<void> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      Get.snackbar("Lokasi", "GPS belum aktif");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar("Lokasi", "Permission ditolak");
      return;
    }

    Position position = await Geolocator.getCurrentPosition();

    currentPosition.value = LatLng(position.latitude, position.longitude);

    selectedPosition.value = currentPosition.value;

    await getAddressFromLatLng();

    mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(currentPosition.value, 17),
    );
  }

  Future<void> getAddressFromLatLng() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        selectedPosition.value.latitude,
        selectedPosition.value.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        selectedAddress.value =
            "${place.street}, ${place.subLocality}, "
            "${place.locality}, ${place.administrativeArea}";
      }
    } catch (e) {
      selectedAddress.value = "Alamat tidak ditemukan";
    }
  }

  void useSelectedLocation() {
    // Mengisi TextField alamat di AddressView
    addressController.addressController.text = selectedAddress.value;

    // Menyimpan alamat
    addressController.address.value = selectedAddress.value;

    // Menyimpan koordinat
    addressController.latitude.value = selectedPosition.value.latitude;

    addressController.longitude.value = selectedPosition.value.longitude;

    Get.back();
  }
}
