import 'package:get_storage/get_storage.dart';

class StorageService {
  static final box = GetStorage();

  // ==========================
  // KEY
  // ==========================

  static const tokenKey = "token";
  static const userNameKey = "user_name";
  static const userEmailKey = "user_email";
  static const userPhoneKey = "user_phone";
  static const userAddressKey = "user_address";
  static const userPhotoKey = "user_photo";

  // ==========================
  // TOKEN
  // ==========================

  static void saveToken(String token) {
    box.write(tokenKey, token);
  }

  static String? get token {
    return box.read(tokenKey);
  }

  static void removeToken() {
    box.remove(tokenKey);
  }

  // ==========================
  // USER NAME
  // ==========================

  static void saveUserName(String name) {
    box.write(userNameKey, name);
  }

  static String get userName {
    return box.read(userNameKey) ?? "";
  }

  static void removeUserName() {
    box.remove(userNameKey);
  }

  // ==========================
  // USER EMAIL
  // ==========================

  static void saveUserEmail(String email) {
    box.write(userEmailKey, email);
  }

  static String get userEmail {
    return box.read(userEmailKey) ?? "";
  }

  static void removeUserEmail() {
    box.remove(userEmailKey);
  }

  // ==========================
  // USER PHONE
  // ==========================

  static void saveUserPhone(String phone) {
    box.write(userPhoneKey, phone);
  }

  static String get userPhone {
    return box.read(userPhoneKey) ?? "";
  }

  static void removeUserPhone() {
    box.remove(userPhoneKey);
  }

  // ==========================
  // USER ADDRESS
  // ==========================

  static void saveUserAddress(String address) {
    box.write(userAddressKey, address);
  }

  static String get userAddress {
    return box.read(userAddressKey) ?? "";
  }

  static void removeUserAddress() {
    box.remove(userAddressKey);
  }

  // ==========================
  // USER PHOTO
  // ==========================

  static void saveUserPhoto(String photo) {
    box.write(userPhotoKey, photo);
  }

  static String get userPhoto {
    return box.read(userPhotoKey) ?? "";
  }

  static void removeUserPhoto() {
    box.remove(userPhotoKey);
  }

  // ==========================
  // CLEAR ALL USER DATA
  // ==========================

  static void clearUserData() {
    removeToken();
    removeUserName();
    removeUserEmail();
    removeUserPhone();
    removeUserAddress();
    removeUserPhoto();
  }
}
