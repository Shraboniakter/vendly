import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_dropdown_button.dart';

class CreateServiceScreen extends StatefulWidget {
  const CreateServiceScreen({super.key});

  @override
  _CreateServiceScreenState createState() => _CreateServiceScreenState();
}

class _CreateServiceScreenState extends State<CreateServiceScreen> {
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  int currentStep = 1;
  final int totalSteps = 2;

  double get progress => currentStep / totalSteps;
  late final theme = Theme.of(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading:

        IconButton(
          icon: CircleAvatar(
            backgroundColor: theme.colorScheme.surface,
              child: Icon(Icons.arrow_back, color: Colors.black)),
          onPressed: () {
            if (currentStep > 1) {
              setState(() => currentStep--);
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: Text(
          currentStep == 1 ? "Create A Event" : "Add A Package",
          style: TextStyle(fontSize:18.sp,color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,

        bottom: PreferredSize(
          preferredSize: Size.fromHeight(6),
          child: Stack(
            children: [
              Container(
                height: 4,
                width: double.infinity,
                color: Colors.grey[200],
              ),
              AnimatedContainer(
                duration: Duration(milliseconds: 400),
                height: 4,

                width: MediaQuery.of(context).size.width * progress,
                decoration: BoxDecoration(
                  color: Colors.deepPurpleAccent,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: currentStep == 1 ? _buildEventForm() : _buildPackageForm(),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF7B61FF),
            minimumSize: Size(double.infinity, 55),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: () {
            setState(() {
              if (currentStep < totalSteps) {
                currentStep++;
              } else {
                Navigator.pushNamed(context, RouteName.searchResultDetailsScreen);

              }
            });
          },
          child: Text(
            currentStep == 1 ? "Next" : "Save",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildEventForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildUploadButton("Add Business Cover Image"),
        SizedBox(height: 20),
        _buildLabel("Event Service Name"),
        _buildTextField("Enter your event name",icon:  Icons.storefront),
        SizedBox(height: 20),
        _buildLabel("Descriptions"),
        _buildTextField("Enter text here...",icon:  Icons.edit, maxLines: 4),
        SizedBox(height: 20),
        _buildLabel("Category"),
        CustomMultiSelectDropdown(
          peffixIcon: Icon(Icons.select_all),
          items: const ["Flutter", "Dart", "Firebase", "API Integration"],
          hint: "Select ",
        ),
        SizedBox(height: 20),
        _buildLabel("Subcategory"),
        CustomMultiSelectDropdown(
          peffixIcon: Icon(Icons.select_all),
          items: const ["Flutter", "Dart", "Firebase", "API Integration"],
          hint: "Select ",
        ),
        SizedBox(height: 20),
        _buildLabel("Operated Services "),
        CustomMultiSelectDropdown(
          peffixIcon: Icon(Icons.home_outlined),
          items: const ["Flutter", "Dart", "Firebase", "API Integration"],
          hint: "Home ",
        ),
        SizedBox(height: 20),
        _buildLabel("Specialties "),
        CustomMultiSelectDropdown(
          peffixIcon: Icon(Icons.group_add_outlined),
          items: const ["Flutter", "Dart", "Firebase", "API Integration"],
          hint: "Select Specialist",
        ),
        SizedBox(height: 20),
        _buildLabel("Service Area"),
        _buildTextField("Enter your address",icon:  Icons.location_on_outlined),
        SizedBox(height: 20),
        _buildLabel("Portfolio"),

        GestureDetector(
          onTap: _pickImage,
          child: Container(
            width: double.infinity,
            height: 180,
            decoration: BoxDecoration(
              color: Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: _selectedImage != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.file(
                      _selectedImage!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 40,
                        color: Colors.black54,
                      ),
                      SizedBox(height: 12),

                      Text(
                        "Upload your portfolio image/video",
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildPackageForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.add, size: 18),
              label: Text("Add New"),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.deepPurpleAccent,
                side: BorderSide(color: Colors.deepPurpleAccent),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 10),
        _buildUploadButton("Add Service Image"),
        SizedBox(height: 20),
        _buildLabel("Package Name"),
        _buildTextField("Enter your business name",icon:  Icons.storefront),
        SizedBox(height: 20),
        _buildLabel("Package Summary"),
        _buildTextField("Enter text here...",icon:  Icons.edit_outlined, maxLines: 4),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLabel("Service Included"),
            InkWell(
              onTap: (){},
                child: Text("Add more", style: TextStyle(color: Colors.deepPurpleAccent))),
          ],
        ),
        _buildTextField("Enter text here...", ),
        SizedBox(height: 20),
        _buildLabel("Budget Range"),
        Row(
          children: [
            Expanded(child: _buildTextField("\$",)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text("-", style: TextStyle(fontSize: 24, color: Colors.black54)),
            ),
            Expanded(child: _buildTextField("\$",)),
          ],
        ),
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: TextStyle(fontSize: 16)),
    );
  }

  Widget _buildTextField(String hint, {IconData ?icon, int maxLines = 1}) {
      return TextField(
        cursorColor: Colors.grey,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.grey),
          filled: true,
          fillColor: ColorManager.normal25,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
        ),
      );
  }

  Widget _buildUploadButton(String label) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        color: ColorManager.normal25,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_photo_alternate_outlined, color: Colors.black54),
          SizedBox(width: 10),
          Text(label, style: TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}
