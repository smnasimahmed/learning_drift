import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/database_helper/insert_data.dart';

class CreateBlogController extends GetxController {
  Categories? selectedOption;
  final List<Categories> options = [Categories.sport, Categories.politics];
  TextEditingController authorNameController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void setNewValue(Categories? newValue) {
    selectedOption = newValue;
    update();
  }

  // Validation Functions
  String? validateTitle() {
    final text = titleController.text.trim();
    if (text.isEmpty) return 'Title cannot be empty';
    if (text.length < 5) return 'Title must be at least 5 characters';
    return null;
  }

  String? validateContent() {
    final text = contentController.text.trim();
    if (text.isEmpty) return 'Content cannot be empty';
    if (text.length < 5) return 'Content must be at least 5 characters';
    return null;
  }

  String? validateAuthorName() {
    final text = authorNameController.text.trim();
    if (text.isEmpty) return 'Author name cannot be empty';
    if (text.length < 5) return 'Author name must be at least 5 characters';
    return null;
  }

  String? validateDropdown() {
    if (selectedOption == null) return 'Please select an option';
    return null;
  }

  void upload() {
    formKey.currentState!.validate();

    if (formKey.currentState!.validate()) {
      insertPostData(
        creatorName: authorNameController.text,
        category: selectedOption!,
        blogTitle: titleController.text,
        blogContent: contentController.text,
      );
      Get.back();
    } else {
      // Invalid fields
      Get.snackbar('Error', 'Please correct the errors.');
    }
  }

  // Function to check all validations
  // bool validateAll() {
  //   return validateTitle() == null &&
  //       validateContent() == null &&
  //       validateAuthorName() == null &&
  //       validateDropdown() == null;
  // }

  @override
  void dispose() {
    authorNameController.dispose();
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }
}
