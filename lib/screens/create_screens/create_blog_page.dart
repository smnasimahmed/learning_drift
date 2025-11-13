import 'package:blog_drift_app/data/database_helper/insert_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'create_blog_controller.dart';

class CreateBlogPage extends StatelessWidget {
  const CreateBlogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreateBlogController>(
      init: CreateBlogController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Create Blog'),
            leading: GestureDetector(onTap: () => Get.back(), child: Icon(Icons.keyboard_arrow_left)),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26.0, vertical: 20),
            child: ElevatedButton(
              onPressed: controller.upload,
              style: ButtonStyle(
                minimumSize: WidgetStateProperty.all(Size(double.infinity, 50)),
                shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              ),
              child: Text('Upload'),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: controller.titleController,
                    decoration: InputDecoration(hintText: 'Enter Blog Title'),
                    validator: (_) => controller.validateTitle(),
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: controller.contentController,
                    decoration: InputDecoration(hintText: 'Enter Content'),
                    validator: (_) => controller.validateContent(),
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: controller.authorNameController,
                    decoration: InputDecoration(hintText: 'Enter Author Name'),
                    validator: (_) => controller.validateAuthorName(),
                  ),
                  SizedBox(height: 12),
                  DropdownButtonFormField<Categories>(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    ),
                    hint: Text('Select an option'),
                    initialValue: controller.selectedOption,
                    onChanged: controller.setNewValue,
                    validator: (_) => controller.validateDropdown(),
                    items: controller.options
                        .map<DropdownMenuItem<Categories>>(
                          (Categories value) => DropdownMenuItem<Categories>(value: value, child: Text(value.value)),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
