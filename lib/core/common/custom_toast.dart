import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Shows a custom toast message using GetX snackbar
SnackbarController showCustomToast({
  required String title,
  required String description,
  required Color color,
}) {
  return Get.snackbar(
    title,
    '',

    messageText: Text(
      description,
      style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.w500),
    ),
    snackPosition: SnackPosition.TOP,
    backgroundColor: Colors.grey[200]!,
    colorText: color,
    borderColor: color,

    borderWidth: 1,
  );
}
