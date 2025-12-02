import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:b_soft_appliction/core/utils/debuprint.dart';

class FormVM extends GetxController {
  // Form key for validation
  final formKey = GlobalKey<FormState>();

  // Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  // Observable states
  final isSubmitting = false.obs;
  final successMessage = ''.obs;

  @override
  void onClose() {
    // Dispose controllers to prevent memory leaks
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  // Validation methods
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name';
    }
    if (value.trim().length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your phone number';
    }
    final phoneRegex = RegExp(r'^[0-9]{10}$');
    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Please enter a valid 10-digit phone number';
    }
    return null;
  }

  // Submit form method
  Future<void> submitForm() async {
    // Hide previous success message
    successMessage.value = '';

    // Validate form
    if (!formKey.currentState!.validate()) {
      Get.snackbar(
        'Validation Error',
        'Please fix the errors in the form',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    // Set loading state
    isSubmitting.value = true;

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Log form data
      consolePrint('Form submitted successfully');
      consolePrint('Name: ${nameController.text.trim()}');
      consolePrint('Email: ${emailController.text.trim()}');
      consolePrint('Phone: ${phoneController.text.trim()}');

      // Show success message
      successMessage.value =
          'Form submitted successfully! We\'ll contact you soon.';

      // Show success snackbar
      // Get.snackbar(
      //   'Success',
      //   'Your form has been submitted successfully',
      //   snackPosition: SnackPosition.BOTTOM,
      //   backgroundColor: Colors.green.shade100,
      //   colorText: Colors.green.shade900,
      //   duration: const Duration(seconds: 3),
      //   margin: const EdgeInsets.all(16),
      // );

      // Clear form after successful submission
      await Future.delayed(const Duration(seconds: 2));

      clearForm();
      Get.back();
    } catch (e) {
      consolePrint('Error submitting form: $e');
      Get.snackbar(
        'Error',
        'Failed to submit form. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  // Clear form method
  void clearForm() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    successMessage.value = '';
    formKey.currentState?.reset();
  }

  // Method to pre-fill form (optional)
  void fillFormData({
    required String name,
    required String email,
    required String phone,
  }) {
    nameController.text = name;
    emailController.text = email;
    phoneController.text = phone;
  }
}
