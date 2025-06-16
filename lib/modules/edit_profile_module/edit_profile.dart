// import 'package:attandenceapp/routes/appPages.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:attandenceapp/appTheme/appColors.dart';
// import 'package:attandenceapp/appTheme/appTextTheme.dart';
// import 'package:attandenceapp/modules/edit_profile_module/edit_profile_controller.dart';
// import 'package:attandenceapp/utils/appextensions.dart';
//
// class EditProfile extends StatelessWidget {
//   EditProfile({super.key});
//
//   final EditProfileController controller = Get.put(EditProfileController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         backgroundColor: scaffoldColor,
//         elevation: 0,
//         title: Text(
//           "Edit Profile",
//           style: mediumTextBold.copyWith(color: appBarTitleTextColor),
//         ),
//       ),
//       resizeToAvoidBottomInset: true, // Ensure UI adjusts when keyboard appears
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Center(
//                       child: Stack(
//                         children: [
//                           Container(
//                             height: 120,
//                             width: 120,
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               border: Border.all(color: themeColor, width: 3),
//                             ),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(60),
//                               child: Obx(() {
//                                 if (controller.profileImage.value != null) {
//                                   return Image.file(
//                                     controller.profileImage.value!,
//                                     fit: BoxFit.cover,
//                                   );
//                                 } else if (controller.userDetails.value.data?.userProfileImg != null) {
//                                   return Image.network(
//                                     controller.userDetails.value.data!.userProfileImg!,
//                                     fit: BoxFit.cover,
//                                     errorBuilder: (context, error, stackTrace) {
//                                       return Image.asset(
//                                         "assets/images/person.jpg",
//                                         fit: BoxFit.cover,
//                                       );
//                                     },
//                                   );
//                                 } else {
//                                   return Image.asset(
//                                     "assets/images/person.jpg",
//                                     fit: BoxFit.cover,
//                                   );
//                                 }
//                               }),
//                             ),
//                           ),
//                           Positioned(
//                             bottom: 5,
//                             right: 5,
//                             child: InkWell(
//                               onTap: controller.showImagePickerOptions,
//                               child: Container(
//                                 padding: EdgeInsets.all(5),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(50),
//                                   color: scaffoldColor,
//                                 ),
//                                 child: Icon(
//                                   Icons.camera_alt_outlined,
//                                   color: themeColor,
//                                   size: 20,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     10.kh,
//                     _buildLabel("First Name"),
//                     _buildTextField(false,controller.firstName, "FirstName",TextInputType.text),
//
//                     10.kh,
//                     _buildLabel("Last Name"),
//                     _buildTextField(false,controller.lastName, "LastName", TextInputType.text),
//
//                     10.kh,
//                     _buildLabel("Email"),
//                     _buildTextField(true,controller.email, "Email", TextInputType.emailAddress),
//
//                     10.kh,
//                     _buildLabel("Personal Email"),
//                     _buildTextField(false,controller.personalEmail, "Personal Email", TextInputType.emailAddress),
//
//                     10.kh,
//                     _buildLabel("Phone Number"),
//                     _buildTextField(false,controller.phoneNumber, "Phone Number", TextInputType.phone),
//
//                     10.kh,
//                     _buildLabel("Current Address"),
//                     _buildTextField(false,controller.currentAddress, "Current Address", TextInputType.streetAddress),
//
//                     10.kh,
//                     _buildLabel("Permanent Address"),
//                     _buildTextField(false,controller.permanentAddress, "Permanent Address", TextInputType.streetAddress),
//
//                     10.kh,
//                     _buildLabel("Gender"),
//                     _buildTextField(false,controller.gender, "Gender", TextInputType.text),
//
//                     10.kh,
//                     _buildLabel("Date Of Birth"),
//                     _buildTextField(false,controller.dob, "Date Of Birth",TextInputType.numberWithOptions()),
//
//                     10.kh,
//                     _buildLabel("PanCard No"),
//                     _buildTextField(false,controller.panCardNo, "PanCard No",TextInputType.text),
//
//                     10.kh,
//                     _buildLabel("Emergency Contact No"),
//                     _buildTextField(false,controller.emergencyContactNo, "Emergency Contact No"),
//
//                     10.kh,
//                     _buildLabel("Father Name"),
//                     _buildTextField(false,controller.fatherName, "Father Name"),
//
//                     10.kh,
//                     _buildLabel("Mother Name"),
//                     _buildTextField(false,controller.motherName, "Mother Name"),
//                   ],
//                 ),
//                 20.kh,
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton.icon(
//                         onPressed: () {
//
//                         },
//                         label: Text(
//                           "Save",
//                           style: mediumTextBold.copyWith(color: Colors.white),
//                         ),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: themeColor,
//                           padding: EdgeInsets.symmetric(vertical: 12),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                       ),
//                     ),
//                     15.kh,
//                     Center(
//                       child: InkWell(
//                         onTap: () {
//                           Get.toNamed(Routes.RESET,arguments: "");
//                         },
//                         child: Text(
//                           "Reset Password",
//                           style: TextStyle(
//                             fontWeight: FontWeight.w700,
//                             shadows: [
//                               Shadow(color: themeColor, offset: Offset(0, -3))
//                             ],
//                             color: Colors.transparent,
//                             decoration: TextDecoration.underline,
//                             decorationColor: Colors.blue,
//                             decorationThickness: 1,
//                           ),
//                         ),
//                       ),
//                     ),
//                     10.kh,
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildLabel(String text) {
//     return Text(
//       text,
//       style: mediumTextBold.copyWith(fontSize: 15, color: appBarTitleTextColor),
//     );
//   }
//
//   Widget _buildTextField(bool isEdit,TextEditingController controller, String hint, [TextInputType keyboardType = TextInputType.text]) {
//     return TextField(
//       readOnly: isEdit,
//       controller: controller,
//       keyboardType: keyboardType,
//       decoration: InputDecoration(
//         fillColor: boxShadowColor.withAlpha(30),
//         filled: true,
//         hintText: hint,
//         hintStyle: TextStyle(color: boxShadowColor),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }
//
//
// // import 'package:attandenceapp/appTheme/appColors.dart';
// // import 'package:attandenceapp/appTheme/appTextTheme.dart';
// // import 'package:attandenceapp/modules/edit_profile_module/edit_profile_controller.dart';
// // import 'package:attandenceapp/utils/appextensions.dart';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// //
// // class EditProfile extends StatelessWidget {
// //   EditProfile({super.key});
// //
// //   final EditProfileController controller = Get.put(EditProfileController());
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         centerTitle: true,
// //         backgroundColor: scaffoldColor,
// //         elevation: 0,
// //         title: Text(
// //           "Edit Profile",
// //           style: mediumTextBold.copyWith(color: appBarTitleTextColor),
// //         ),
// //       ),
// //       //resizeToAvoidBottomInset: true,
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
// //         child: Column(
// //           children: [
// //             Expanded(
// //               child: SingleChildScrollView(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Center(
// //                       child: Stack(children: [
// //                         Container(
// //                           height: 120,
// //                           width: 120,
// //                           decoration: BoxDecoration(
// //                             shape: BoxShape.circle,
// //                             border: Border.all(color: themeColor, width: 3),
// //                           ),
// //                           child: ClipRRect(
// //                               borderRadius: BorderRadius.circular(60),
// //                               child: Obx(() {
// //                                 if (controller.profileImage.value != null) {
// //                                   return Image.file(
// //                                     controller.profileImage.value!,
// //                                     fit: BoxFit.cover,
// //                                   );
// //                                 } else if (controller.userDetails.value.data
// //                                         ?.userProfileImg !=
// //                                     null) {
// //                                   return Image.network(
// //                                     controller.userDetails.value.data!
// //                                         .userProfileImg!,
// //                                     fit: BoxFit.cover,
// //                                     errorBuilder: (context, error, stackTrace) {
// //                                       return Image.asset(
// //                                         "assets/images/person.jpg",
// //                                         fit: BoxFit.cover,
// //                                       );
// //                                     },
// //                                   );
// //                                 } else {
// //                                   return Image.asset(
// //                                     "assets/images/person.jpg",
// //                                     fit: BoxFit.cover,
// //                                   );
// //                                 }
// //                               })),
// //                         ),
// //                         Positioned(
// //                             bottom: 5,
// //                             right: 5,
// //                             child: InkWell(
// //                               onTap: () {
// //                                 controller.showImagePickerOptions();
// //                               },
// //                               child: Container(
// //                                   padding: EdgeInsets.all(5),
// //                                   decoration: BoxDecoration(
// //                                     borderRadius: BorderRadius.circular(50),
// //                                     color: scaffoldColor,
// //                                   ),
// //                                   child: Icon(
// //                                     Icons.camera_alt_outlined,
// //                                     color: themeColor,
// //                                     size: 20,
// //                                   )),
// //                             ))
// //                       ]),
// //                     ),
// //                     10.kh,
// //                     Text(
// //                       "Name",
// //                       style: mediumTextBold.copyWith(
// //                           fontSize: 15, color: appBarTitleTextColor),
// //                     ),
// //                     TextField(
// //                       controller: controller.userName,
// //                       keyboardType: TextInputType.text,
// //                       decoration: InputDecoration(
// //                         fillColor: boxShadowColor.withAlpha(30),
// //                         filled: true,
// //                         hintText: "UserName",
// //                         hintStyle: TextStyle(color: boxShadowColor),
// //                         border: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10)),
// //                         enabledBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10),
// //                             borderSide: BorderSide.none),
// //                         focusedBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10),
// //                             borderSide: BorderSide.none),
// //                       ),
// //                     ),
// //                     5.kh,
// //                     Text(
// //                       "Email",
// //                       style: mediumTextBold.copyWith(
// //                           fontSize: 15, color: appBarTitleTextColor),
// //                     ),
// //                     TextField(
// //                       controller: controller.email,
// //                       keyboardType: TextInputType.emailAddress,
// //                       decoration: InputDecoration(
// //                         fillColor: boxShadowColor.withAlpha(30),
// //                         filled: true,
// //                         hintText: "Email",
// //                         hintStyle: TextStyle(color: boxShadowColor),
// //                         border: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10)),
// //                         enabledBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10),
// //                             borderSide: BorderSide.none),
// //                         focusedBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10),
// //                             borderSide: BorderSide.none),
// //                       ),
// //                     ),
// //                     5.kh,
// //                     Text(
// //                       "Phone Number",
// //                       style: mediumTextBold.copyWith(
// //                           fontSize: 15, color: appBarTitleTextColor),
// //                     ),
// //                     TextField(
// //                       controller: controller.phoneNumber,
// //                       keyboardType: TextInputType.numberWithOptions(),
// //                       decoration: InputDecoration(
// //                         fillColor: boxShadowColor.withAlpha(30),
// //                         filled: true,
// //                         hintText: "Phone Number",
// //                         hintStyle: TextStyle(color: boxShadowColor),
// //                         border: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10)),
// //                         enabledBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10),
// //                             borderSide: BorderSide.none),
// //                         focusedBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10),
// //                             borderSide: BorderSide.none),
// //                       ),
// //                     ),
// //                     5.kh,
// //                     Text(
// //                       "Address",
// //                       style: mediumTextBold.copyWith(
// //                           fontSize: 15, color: appBarTitleTextColor),
// //                     ),
// //                     TextField(
// //                       controller: controller.address,
// //                       decoration: InputDecoration(
// //                         fillColor: boxShadowColor.withAlpha(30),
// //                         filled: true,
// //                         hintText: "Address",
// //                         hintStyle: TextStyle(color: boxShadowColor),
// //                         border: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10)),
// //                         enabledBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10),
// //                             borderSide: BorderSide.none),
// //                         focusedBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(10),
// //                             borderSide: BorderSide.none),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //             Column(
// //               children: [
// //                 SizedBox(
// //                   width: double.infinity,
// //                   child: ElevatedButton.icon(
// //                     onPressed: () {
// //                       //Get.toNamed(AppRoutes.changePassword);
// //                     },
// //                     label: Text(
// //                       "Save",
// //                       style: mediumTextBold.copyWith(color: Colors.white),
// //                     ),
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: themeColor,
// //                       padding: EdgeInsets.symmetric(vertical: 12),
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(10),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //                 10.kh,
// //                 Center(
// //                   child: Text(
// //                     "Reset Password",
// //                     style: TextStyle(
// //                       fontWeight: FontWeight.w700,
// //                       shadows: [
// //                         Shadow(color: themeColor, offset: Offset(0, -3))
// //                       ],
// //                       color: Colors.transparent,
// //                       decoration: TextDecoration.underline,
// //                       decorationColor: Colors.blue,
// //                       decorationThickness: 1,
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// // Padding(
// // padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
// // child: Column(
// // children: [
// // Center(
// // child: Stack(children: [
// // Container(
// // height: 120,
// // width: 120,
// // decoration: BoxDecoration(
// // shape: BoxShape.circle,
// // border: Border.all(color: themeColor, width: 3),
// // ),
// // child: ClipRRect(
// // borderRadius: BorderRadius.circular(60),
// // child: Obx(() {
// // if (controller.profileImage.value != null) {
// // return Image.file(
// // controller.profileImage.value!,
// // fit: BoxFit.cover,
// // );
// // } else if (controller
// //     .userDetails.value.data?.userProfileImg !=
// // null) {
// // return Image.network(
// // controller
// //     .userDetails.value.data!.userProfileImg!,
// // fit: BoxFit.cover,
// // errorBuilder: (context, error, stackTrace) {
// // return Image.asset(
// // "assets/images/person.jpg",
// // fit: BoxFit.cover,
// // );
// // },
// // );
// // } else {
// // return Image.asset(
// // "assets/images/person.jpg",
// // fit: BoxFit.cover,
// // );
// // }
// // })),
// // ),
// // Positioned(
// // bottom: 5,
// // right: 5,
// // child: InkWell(
// // onTap: () {
// // controller.showImagePickerOptions();
// // },
// // child: Container(
// // padding: EdgeInsets.all(5),
// // decoration: BoxDecoration(
// // borderRadius: BorderRadius.circular(50),
// // color: scaffoldColor,
// // ),
// // child: Icon(
// // Icons.camera_alt_outlined,
// // color: themeColor,
// // size: 20,
// // )),
// // ))
// // ]),
// // ),
// // 10.kh,
// // Text(
// // "Name",
// // style: mediumTextBold.copyWith(
// // fontSize: 15, color: appBarTitleTextColor),
// // ),
// // TextField(
// // controller: controller.userName,
// // keyboardType: TextInputType.text,
// // decoration: InputDecoration(
// // fillColor: boxShadowColor.withAlpha(30),
// // filled: true,
// // hintText: "UserName",
// // hintStyle: TextStyle(color: boxShadowColor),
// // border: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10)),
// // enabledBorder: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10),
// // borderSide: BorderSide.none),
// // focusedBorder: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10),
// // borderSide: BorderSide.none),
// // ),
// // ),
// // 5.kh,
// // Text(
// // "Email",
// // style: mediumTextBold.copyWith(
// // fontSize: 15, color: appBarTitleTextColor),
// // ),
// // // 5.kh,
// // TextField(
// // controller: controller.email,
// // keyboardType: TextInputType.emailAddress,
// // decoration: InputDecoration(
// // fillColor: boxShadowColor.withAlpha(30),
// // filled: true,
// // hintText: "Email",
// // hintStyle: TextStyle(color: boxShadowColor),
// // border: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10)),
// // enabledBorder: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10),
// // borderSide: BorderSide.none),
// // focusedBorder: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10),
// // borderSide: BorderSide.none),
// // ),
// // ),
// // 5.kh,
// // Text(
// // "Phone Number",
// // style: mediumTextBold.copyWith(
// // fontSize: 15, color: appBarTitleTextColor),
// // ),
// // // 5.kh,
// // TextField(
// // controller: controller.phoneNumber,
// // keyboardType: TextInputType.numberWithOptions(),
// // decoration: InputDecoration(
// // fillColor: boxShadowColor.withAlpha(30),
// // filled: true,
// // hintText: "Phone Number",
// // hintStyle: TextStyle(color: boxShadowColor),
// // border: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10)),
// // enabledBorder: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10),
// // borderSide: BorderSide.none),
// // focusedBorder: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10),
// // borderSide: BorderSide.none),
// // ),
// // ),
// // 5.kh,
// // Text(
// // "Address",
// // style: mediumTextBold.copyWith(
// // fontSize: 15, color: appBarTitleTextColor),
// // ),
// // // 5.kh,
// // TextField(
// // controller: controller.address,
// // decoration: InputDecoration(
// // fillColor: boxShadowColor.withAlpha(30),
// // filled: true,
// // hintText: "Address",
// // hintStyle: TextStyle(color: boxShadowColor),
// // border: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10)),
// // enabledBorder: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10),
// // borderSide: BorderSide.none),
// // focusedBorder: OutlineInputBorder(
// // borderRadius: BorderRadius.circular(10),
// // borderSide: BorderSide.none),
// // ),
// // ),
// // // Spacer(),
// // SizedBox(
// // width: double.infinity,
// // child: ElevatedButton.icon(
// // onPressed: () {
// // //Get.toNamed(AppRoutes.changePassword); // Navigate to Change Password Screen
// // },
// // label: Text(
// // "Save",
// // style:
// // mediumTextBold.copyWith(color: Colors.white),
// // ),
// // style: ElevatedButton.styleFrom(
// // backgroundColor: themeColor,
// // // Match your app's theme
// // padding: EdgeInsets.symmetric(vertical: 12),
// // shape: RoundedRectangleBorder(
// // borderRadius: BorderRadius.circular(10),
// // ),
// // ),
// // ),
// // ),
// // 10.kh,
// // Center(
// // child: Text(
// // "Reset Password",
// // style: TextStyle(
// // fontWeight: FontWeight.w700,
// // shadows: [
// // Shadow(color: themeColor, offset: Offset(0, -3))
// // ],
// // color: Colors.transparent,
// // decoration: TextDecoration.underline,
// // decorationColor: Colors.blue,
// // decorationThickness: 1,
// // ),
// // ),
// // )
// // ],
// // ),
// // ),
