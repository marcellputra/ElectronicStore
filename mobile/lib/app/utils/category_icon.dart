import 'package:flutter/material.dart';

IconData getCategoryIcon(String categoryName) {
  switch (categoryName.toLowerCase()) {
    case "smartphone":
      return Icons.smartphone;

    case "laptop":
      return Icons.laptop_mac;

    case "tablet":
      return Icons.tablet_mac;

    case "smartwatch":
      return Icons.watch;

    case "headphone":
      return Icons.headphones;

    case "earbuds":
      return Icons.earbuds;

    case "keyboard":
      return Icons.keyboard;

    case "mouse":
      return Icons.mouse;

    case "monitor":
      return Icons.monitor;

    case "printer":
      return Icons.print;

    case "kamera":
      return Icons.camera_alt;

    case "speaker":
      return Icons.speaker;

    case "televisi":
      return Icons.tv;

    case "storage":
      return Icons.sd_storage;

    case "networking":
      return Icons.router;

    case "gaming":
      return Icons.sports_esports;

    case "komponen pc":
      return Icons.memory;

    case "aksesoris":
      return Icons.cable;

    case "smart home":
      return Icons.home;

    case "wearable":
      return Icons.devices_other;

    default:
      return Icons.category;
  }
}