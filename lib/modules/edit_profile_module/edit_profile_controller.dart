// import 'dart:io';
//
// import 'package:attandenceapp/data/user_data_response.dart';
// import 'package:attandenceapp/networking/api_client.dart';
// import 'package:attandenceapp/utils/user_preferences.dart';
// import 'package:attandenceapp/widgets/mySnackbar.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
// import 'package:image_picker/image_picker.dart';
//
// class EditProfileController extends GetxController{
//
//   Rx<UserDataResponse> userDetails = UserDataResponse().obs;
//   var showLoader = false.obs;
//   TextEditingController firstName = TextEditingController();
//   TextEditingController lastName = TextEditingController();
//   TextEditingController email = TextEditingController();
//
//   TextEditingController personalEmail = TextEditingController();
//   TextEditingController phoneNumber = TextEditingController();
//   TextEditingController currentAddress = TextEditingController();
//   TextEditingController permanentAddress = TextEditingController();
//
//   TextEditingController gender = TextEditingController();
//   TextEditingController dob = TextEditingController();
//   TextEditingController panCardNo = TextEditingController();
//
//   TextEditingController emergencyContactNo = TextEditingController();
//   TextEditingController fatherName = TextEditingController();
//   TextEditingController motherName = TextEditingController();
//
//   var profileImage = Rx<File?>(null);
//   final ImagePicker _picker = ImagePicker();
//
//   @override
//   Future<void> onInit() async {
//     super.onInit();
//     await getUserDetails();
//     await dataFiller();
//     String? userId = await UserPref().getUserID();
//   }
//
//   Future<void> pickImage(ImageSource source) async {
//     final pickedFile = await _picker.pickImage(source: source);
//     if (pickedFile != null) {
//       profileImage.value = File(pickedFile.path);
//     }
//   }
//
//   Future<void> dataFiller() async{
//     if (userDetails.value.data?.firstName != null) {
//       firstName.text = userDetails.value.data!.firstName!;
//     } else {
//       firstName.text = "N/A";
//     }
//     if(userDetails.value.data?.lastName != null){
//       lastName.text = userDetails.value.data!.lastName!;
//     }
//     else{
//       lastName.text = "N/A";
//     }
//     if (userDetails.value.data?.email != null) {
//       email.text = userDetails.value.data!.email!;
//     } else {
//       email.text = "N/A";
//     }
//     if (userDetails.value.data?.personalEmail != null) {
//       personalEmail.text = userDetails.value.data!.personalEmail!;
//     } else {
//       personalEmail.text = "N/A";
//     }
//     if (userDetails.value.data?.mobileNumber != null) {
//       phoneNumber.text = userDetails.value.data!.mobileNumber!;
//     } else {
//       email.text = "N/A";
//     }
//     if (userDetails.value.data?.currentAddress != null) {
//       currentAddress.text = userDetails.value.data!.currentAddress!;
//     } else {
//       currentAddress.text = "N/A";
//     }
//     if (userDetails.value.data?.permanentAddress != null) {
//       permanentAddress.text = userDetails.value.data!.permanentAddress!;
//     } else {
//       permanentAddress.text = "N/A";
//     }
//     if (userDetails.value.data?.gender != null) {
//       gender.text = userDetails.value.data!.gender!;
//     } else {
//       gender.text = "N/A";
//     }
//     if (userDetails.value.data?.dateOfBirth != null) {
//       dob.text = userDetails.value.data!.dateOfBirth!;
//     } else {
//       dob.text = "N/A";
//     }
//     if (userDetails.value.data?.panCardNumber != null) {
//       panCardNo.text = userDetails.value.data!.panCardNumber!;
//     } else {
//       panCardNo.text = "N/A";
//     }
//     if (userDetails.value.data?.emergencyContactNo != null) {
//       emergencyContactNo.text = userDetails.value.data!.emergencyContactNo!;
//     } else {
//       emergencyContactNo.text = "N/A";
//     }
//     if (userDetails.value.data?.fatherName != null) {
//       fatherName.text = userDetails.value.data!.fatherName!;
//     } else {
//       fatherName.text = "N/A";
//     }
//     if (userDetails.value.data?.motherName != null) {
//       motherName.text = userDetails.value.data!.motherName!;
//     } else {
//       motherName.text = "N/A";
//     }
//
//
//   }
//
//   Future<void> getUserDetails() async {
//     showLoader.value = true;
//     var apiClient = ApiClient();
//     String? userId = await UserPref().getUserID();
//     await apiClient.userData(userId).then((value) {
//       if (value.status == true) {
//         print("User Details : ${value.data}");
//         userDetails.value = value;
//         print(value.data?.userProfileImg);
//         showLoader.value = false;
//       } else {
//         print("Api Response Error: $value");
//         showLoader.value = false;
//         showSnackbar('OOPS', value.message ?? '');
//       }
//     }).onError((error, stackTrace) {
//       showLoader.value = false;
//       print("Api Error: $error");
//       if (error is DioException) {
//         // if (error.response?.statusCode == 401) {
//         //   SessionExpiredDialog.show(Get.context!);
//         // }
//         // else {
//         //   showSnackbar("OOPS", error.toString());
//         // }
//       } else {
//         showSnackbar("OOPS", error.toString());
//       }
//     });
//   }
//
//   void showImagePickerOptions() {
//     Get.bottomSheet(
//       Container(
//         padding: EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//         ),
//         child: Wrap(
//           children: [
//             ListTile(
//               leading: Icon(Icons.camera),
//               title: Text('Take a Photo'),
//               onTap: () {
//                 Get.back();
//                 pickImage(ImageSource.camera);
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.photo_library),
//               title: Text('Choose from Gallery'),
//               onTap: () {
//                 Get.back();
//                 pickImage(ImageSource.gallery);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }