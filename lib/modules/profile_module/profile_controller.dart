import 'dart:io';
import 'package:attandenceapp/data/user_data_response.dart';
import 'package:attandenceapp/modules/dashboard_module/dashboard_controller.dart';
import 'package:attandenceapp/networking/api_client.dart';
import 'package:attandenceapp/networking/dio_interceptor.dart';
import 'package:attandenceapp/routes/appPages.dart';
import 'package:attandenceapp/utils/user_preferences.dart';
import 'package:attandenceapp/widgets/mySnackbar.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as di;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  Rx<UserDataResponse> userDetails = UserDataResponse().obs;
  var showLoader = false.obs;

  var profileImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  @override
  Future<void> onInit() async {
    super.onInit();
    await getUserDetails();
  }

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      final extension = file.path.split('.').last.toLowerCase();
      if (extension == 'png' || extension == 'jpg' || extension == 'jpeg') {
        await updateProfilePicture(file);
      } else {
        showSnackbar("Error", "Only PNG and JPG images are allowed");
      }
    }
  }

  Future<void> updateProfilePicture(File imageFile) async {
    showLoader.value = true;
    try {
      print("Uploading file: ${imageFile.path}");
      print("File size: ${imageFile.lengthSync()} bytes");
      print("File extension: ${imageFile.path.split('.').last}");
      var apiClient = ApiClient();
      String userId = await UserPref().getUserID();
      di.MultipartFile multipartImage = await di.MultipartFile.fromFile(
        imageFile.path,
        filename: "profile_pic.png",
        contentType: di.DioMediaType("image", "png"), // Ensure correct content type
      );
      var response = await apiClient.updateProfilePic(userId, {"image": multipartImage});
      if (response.status == true) {
        showSnackbar("Success", "Profile picture updated successfully");
        profileImage.value = imageFile;
        if (Get.isRegistered<DashBoardController>()) {
          Get.find<DashBoardController>().fetchDashboardData();
        } else {
          print("DashboardController is not registered.");
        }
      } else {
        showSnackbar("Error", response.message ?? "Failed to update profile picture");
      }
    } on DioException catch (error) {
      if (error.response?.statusCode == 500) {
        showSnackbar("Error", "Server error: Only PNG and JPG images are allowed");
      } else {
        showSnackbar("Error", "Failed to update profile picture: ${error.message}");
      }
    } catch (e) {
      showSnackbar("Error", "An unexpected error occurred: ${e.toString()}");
    } finally {
      showLoader.value = false;
    }
  }

  Future<void> getUserDetails() async {
    showLoader.value = true;
    var apiClient = ApiClient();
    var token = await UserPref().getToken(); // Get token from preferences

    String? userId = await UserPref().getUserID();
    try {
      var response = await apiClient.userData(userId, 'Bearer $token');
      if (response.status = true) {
        userDetails.value = response;
        showLoader.value = false;
      } else {
        // print("Api Response Error: $response");
        showLoader.value = false;
        showSnackbar('Api Response Error', response.message ?? '');
      }
    } on DioException catch (error) {
      DioInterceptor.handleApiError(error);
    } finally {
      showLoader.value = false;
    }
  }

  Future<void> logoutUser() async {
    // print("Logging out user...");
    await UserPref().deleteUserDetails();
    // print("User details deleted");

    Get.offAllNamed(Routes.LOGIN);
  }

  void showImagePickerOptions() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.camera),
              title: Text('Take a Photo'),
              onTap: () {
                Get.back();
                pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text('Choose from Gallery'),
              onTap: () {
                Get.back();
                pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }
}
