// import 'package:attandenceapp/appTheme/appColors.dart';
// import 'package:attandenceapp/appTheme/appTextTheme.dart';
// import 'package:attandenceapp/modules/profile_module/profile_controller.dart';
// import 'package:awesome_dialog/awesome_dialog.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class ProfilePage extends GetView<ProfileController> {
//   ProfilePage({super.key});
//
//   final ProfileController controller = Get.put(ProfileController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: scaffoldColor,
//         automaticallyImplyLeading: false,
//         title: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 0),
//           child: Text("Profile",
//               style: mediumTextBold.copyWith(color: appBarTitleTextColor)),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
//           child: Column(
//             children: [
//               // Profile Picture
//               Container(
//                 decoration: BoxDecoration(
//                   boxShadow: [
//                     BoxShadow(
//                         color: Colors.grey,
//                         blurRadius: 2.5,
//                         offset: Offset(0, 1))
//                   ],
//                   borderRadius: BorderRadius.all(Radius.circular(10)),
//                   color: themeColor,
//                 ),
//                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                 child: Row(
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(50),
//                         border: Border.all(color: Color(0xffD3D3D3), width: 2),
//                       ),
//                       child: ClipRRect(
//                           borderRadius: BorderRadius.circular(50),
//                           child: (controller
//                                       .userDetails.value.data?.userProfileImg !=
//                                   null)
//                               ? Image.network(
//                                   controller
//                                       .userDetails.value.data!.userProfileImg!,
//                                   height: 85,
//                                   width: 85,
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (context, error, stackTrace) {
//                                     return Image.asset(
//                                       "assets/images/person.jpg",
//                                       height: 85,
//                                       width: 85,
//                                       fit: BoxFit.cover,
//                                     );
//                                   },
//                                 )
//                               : Image.asset(
//                                   "assets/images/person.jpg",
//                                   height: 85,
//                                   width: 85,
//                                   fit: BoxFit.cover,
//                                 )),
//                     ),
//                     SizedBox(
//                       width: 10,
//                     ),
//                     Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           (controller.userDetails.value.data?.firstName !=
//                                       null ||
//                                   controller.userDetails.value.data?.lastName !=
//                                       null)
//                               ? "${controller.userDetails.value.data!.firstName.toString()} ${controller.userDetails.value.data!.lastName.toString()}"
//                               : "N/A",
//                           style: mediumTextBold,
//                         ),
//                         Text(
//                           "App Developer",
//                           style: smallTextRegular,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 20),
//               // User Info
//               Card(
//                 color: scaffoldColor,
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Column(
//                   children: [
//                     ListTile(
//                       leading: Icon(Icons.person, color: Colors.blue),
//                       title: Text("Name",style: mediumTextBold.copyWith(fontSize: 13,color: textFieldTextColor.withAlpha(125))),
//                       subtitle: Text((controller
//                                       .userDetails.value.data?.firstName !=
//                                   null ||
//                               controller.userDetails.value.data?.lastName !=
//                                   null)
//                           ? "${controller.userDetails.value.data!.firstName.toString()} ${controller.userDetails.value.data!.lastName.toString()}"
//                           : "N/A"),
//                     ),
//                     Divider(),
//                     ListTile(
//                       leading: Icon(Icons.business, color: Colors.blue),
//                       title: Text("Department",style: mediumTextBold.copyWith(fontSize: 13,color: textFieldTextColor.withAlpha(125))),
//                       subtitle: Text((controller
//                                   .userDetails.value.data?.designationName !=
//                               null)
//                           ? controller.userDetails.value.data!.designationName
//                               .toString()
//                           : "N/A"),
//                     ),
//                     Divider(),
//                     ListTile(
//                       leading: Icon(Icons.email, color: Colors.blue),
//                       title: Text("Emailsss",style: mediumTextBold.copyWith(fontSize: 13,color: textFieldTextColor.withAlpha(125))),
//                       subtitle: Text(
//                           (controller.userDetails.value.data?.email != null)
//                               ? controller.userDetails.value.data!.email
//                                   .toString()
//                               : "N/A"),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 20),
//
//               // Attendance Summary
//               Card(
//                 color: scaffoldColor,
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Column(
//                   children: [
//                     ListTile(
//                       leading: Icon(Icons.check_circle, color: Colors.green),
//                       title: Text("Total Present Days",style: mediumTextBold.copyWith(fontSize: 13,color: textFieldTextColor.withAlpha(125))),
//                       trailing: Text("20"),
//                     ),
//                     Divider(),
//                     ListTile(
//                       leading: Icon(Icons.cancel, color: Colors.red),
//                       title: Text("Total Absent Days",style: mediumTextBold.copyWith(fontSize: 13,color: textFieldTextColor.withAlpha(125))),
//                       trailing: Text("5"),
//                     ),
//                     Divider(),
//                     ListTile(
//                       leading: Icon(Icons.pie_chart, color: Colors.blue),
//                       title: Text("Attendance Percentage"),
//                       trailing: Text("80%"),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 20),
//
//               Card(
//                 color: scaffoldColor,
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Column(
//                   children: [
//                     ListTile(
//                       leading: Icon(Icons.edit, color: Colors.green),
//                       title: Text("Edit Profile",style: mediumTextBold.copyWith(fontSize: 13,color: textFieldTextColor.withAlpha(125))),
//                       trailing: Icon(
//                         Icons.keyboard_arrow_right,
//                         size: 20,
//                       ),
//                     ),
//                     Divider(),
//                     ListTile(
//                       leading: Icon(Icons.settings, color: Colors.grey),
//                       title: Text("Settingsdsdw",style: mediumTextBold.copyWith(fontSize: 13,color: textFieldTextColor.withAlpha(125))),
//                       trailing: Icon(
//                         Icons.keyboard_arrow_right,
//                         size: 20,
//                       ),
//                     ),
//                     Divider(),
//                     InkWell(
//                       onTap: () {
//                         AwesomeDialog(
//                           btnCancelColor: checkInBtnColor,
//                           btnOkColor: checkOutBtnColor,
//                           context: context,
//                           dialogType: DialogType.noHeader, // Warning dialog for confirmation
//                           borderSide: const BorderSide(
//                             color: themeColor, // Red border to indicate warning
//                             width: 2,
//                           ),
//                           width: 320,
//                           buttonsBorderRadius: const BorderRadius.all(
//                             Radius.circular(10),
//                           ),
//                           dismissOnTouchOutside: false,
//                           dismissOnBackKeyPress: false,
//                           headerAnimationLoop: true,
//                           animType: AnimType.topSlide,
//                           title: 'Logout Confirmation',
//                           desc: 'Are you sure you want to logout?',
//                           showCloseIcon: false,
//                           btnCancelText: "Cancel",
//                           btnCancelOnPress: () {
//                             //Get.back();
//                           },
//                           btnOkText: "Logout",
//                           btnOkOnPress: () {
//                            // Get.back();
//                             //controller.logoutUser();
//                             //Get.offAllNamed(Routes.LOGIN);// Call your logout function
//                           },
//                         ).show();
//                       },
//                       child: ListTile(
//                         leading: Icon(Icons.logout, color: Colors.red),
//                         title: Text("Logout",style: mediumTextBold.copyWith(fontSize: 13,color: textFieldTextColor.withAlpha(125))),
//                         trailing: Icon(
//                           Icons.keyboard_arrow_right,
//                           size: 20,
//                         ),
//                       ),
//                     ),
//
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:attandenceapp/appTheme/appColors.dart';
// import 'package:attandenceapp/appTheme/appTextTheme.dart';
// import 'package:attandenceapp/modules/profile_module/profile_controller.dart';
// import 'package:awesome_dialog/awesome_dialog.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class ProfilePage extends GetView<ProfileController> {
//   ProfilePage({super.key});
//
//   final ProfileController controller = Get.put(ProfileController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: scaffoldColor,
//       appBar: AppBar(
//         backgroundColor: themeColor,
//         elevation: 0,
//         automaticallyImplyLeading: false,
//         title: Text(
//           "Profile",
//           style: mediumTextBold.copyWith(color: Colors.white),
//         ),
//       ),
//       body: Obx(() => SingleChildScrollView(
//         child: Column(
//           children: [
//             // Profile Header
//             Container(
//               width: double.infinity,
//               color: themeColor,
//               padding: const EdgeInsets.only(bottom: 25),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 10),
//                   // Profile picture
//                   Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(50),
//                       border: Border.all(color: Colors.white, width: 3),
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(50),
//                       child: (controller.userDetails.value.data?.userProfileImg != null)
//                           ? Image.network(
//                         controller.userDetails.value.data!.userProfileImg!,
//                         height: 90,
//                         width: 90,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Image.asset(
//                             "assets/images/person.jpg",
//                             height: 90,
//                             width: 90,
//                             fit: BoxFit.cover,
//                           );
//                         },
//                       )
//                           : Image.asset(
//                         "assets/images/person.jpg",
//                         height: 90,
//                         width: 90,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   // Name
//                   Text(
//                     (controller.userDetails.value.data?.firstName != null ||
//                         controller.userDetails.value.data?.lastName != null)
//                         ? "${controller.userDetails.value.data!.firstName} ${controller.userDetails.value.data!.lastName}"
//                         : "N/A",
//                     style: mediumTextBold.copyWith(
//                       color: Colors.white,
//                       fontSize: 18,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   // Role
//                   Text(
//                     "App Developer",
//                     style: smallTextRegular.copyWith(
//                       color: Colors.white.withOpacity(0.9),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // User Info Card
//                   Card(
//                     elevation: 2,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 8.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
//                             child: Text(
//                               "Personal Information",
//                               style: mediumTextBold.copyWith(
//                                 color: themeColor,
//                                 fontSize: 16,
//                               ),
//                             ),
//                           ),
//                           const Divider(height: 1),
//                           _buildInfoRow(
//                             icon: Icons.person,
//                             title: "Name",
//                             value: (controller.userDetails.value.data?.firstName != null ||
//                                 controller.userDetails.value.data?.lastName != null)
//                                 ? "${controller.userDetails.value.data!.firstName} ${controller.userDetails.value.data!.lastName}"
//                                 : "N/A",
//                           ),
//                           _buildInfoRow(
//                             icon: Icons.business,
//                             title: "Department",
//                             value: (controller.userDetails.value.data?.designationName != null)
//                                 ? controller.userDetails.value.data!.designationName.toString()
//                                 : "N/A",
//                           ),
//                           _buildInfoRow(
//                             icon: Icons.email,
//                             title: "Email",
//                             value: (controller.userDetails.value.data?.email != null)
//                                 ? controller.userDetails.value.data!.email.toString()
//                                 : "N/A",
//                             isLast: true,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   // Attendance Card
//                   Card(
//                     elevation: 2,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 8.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
//                             child: Text(
//                               "Attendance Summary",
//                               style: mediumTextBold.copyWith(
//                                 color: themeColor,
//                                 fontSize: 16,
//                               ),
//                             ),
//                           ),
//                           const Divider(height: 1),
//                           _buildAttendanceRow(
//                             icon: Icons.check_circle,
//                             title: "Present Days",
//                             value: "20",
//                             iconColor: Colors.green,
//                           ),
//                           _buildAttendanceRow(
//                             icon: Icons.cancel,
//                             title: "Absent Days",
//                             value: "5",
//                             iconColor: Colors.red,
//                           ),
//                           _buildAttendanceRow(
//                             icon: Icons.pie_chart,
//                             title: "Attendance %",
//                             value: "80%",
//                             iconColor: Colors.blue,
//                             isLast: true,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   // Settings Card
//                   Card(
//                     elevation: 2,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Column(
//                       children: [
//                         InkWell(
//                           onTap: () {
//                             // Navigate to edit profile
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                             child: Row(
//                               children: [
//                                 Icon(Icons.edit, color: Colors.blue.shade700, size: 22),
//                                 const SizedBox(width: 16),
//                                 Expanded(
//                                   child: Text(
//                                     "Edit Profile",
//                                     style: mediumTextBold.copyWith(fontSize: 15),
//                                   ),
//                                 ),
//                                 const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
//                               ],
//                             ),
//                           ),
//                         ),
//                         const Divider(height: 1),
//                         InkWell(
//                           onTap: () {
//                             // Navigate to settings
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                             child: Row(
//                               children: [
//                                 Icon(Icons.settings, color: Colors.grey.shade700, size: 22),
//                                 const SizedBox(width: 16),
//                                 Expanded(
//                                   child: Text(
//                                     "Settings",
//                                     style: mediumTextBold.copyWith(fontSize: 15),
//                                   ),
//                                 ),
//                                 const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
//                               ],
//                             ),
//                           ),
//                         ),
//                         const Divider(height: 1),
//                         InkWell(
//                           onTap: () {
//                             AwesomeDialog(
//                               btnCancelColor: checkInBtnColor,
//                               btnOkColor: checkOutBtnColor,
//                               context: context,
//                               dialogType: DialogType.noHeader,
//                               borderSide: const BorderSide(
//                                 color: themeColor,
//                                 width: 2,
//                               ),
//                               width: 320,
//                               buttonsBorderRadius: const BorderRadius.all(
//                                 Radius.circular(10),
//                               ),
//                               dismissOnTouchOutside: false,
//                               dismissOnBackKeyPress: false,
//                               headerAnimationLoop: true,
//                               animType: AnimType.topSlide,
//                               title: 'Logout Confirmation',
//                               desc: 'Are you sure you want to logout?',
//                               showCloseIcon: false,
//                               btnCancelText: "Cancel",
//                               btnCancelOnPress: () {
//                                 //Get.back();
//                               },
//                               btnOkText: "Logout",
//                               btnOkOnPress: () {
//                                 // Get.back();
//                                 //controller.logoutUser();
//                                 //Get.offAllNamed(Routes.LOGIN);
//                               },
//                             ).show();
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                             child: Row(
//                               children: [
//                                 const Icon(Icons.logout, color: Colors.red, size: 22),
//                                 const SizedBox(width: 16),
//                                 Expanded(
//                                   child: Text(
//                                     "Logout",
//                                     style: mediumTextBold.copyWith(fontSize: 15),
//                                   ),
//                                 ),
//                                 const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   const SizedBox(height: 24),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       )),
//     );
//   }
//
//   Widget _buildInfoRow({
//     required IconData icon,
//     required String title,
//     required String value,
//     bool isLast = false,
//   }) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             children: [
//               Icon(icon, color: Colors.blue, size: 22),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: mediumTextBold.copyWith(
//                         fontSize: 13,
//                         color: textFieldTextColor.withAlpha(125),
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       value,
//                       style: mediumTextBold.copyWith(fontSize: 15),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         if (!isLast) const Divider(height: 1, indent: 56),
//       ],
//     );
//   }
//
//   Widget _buildAttendanceRow({
//     required IconData icon,
//     required String title,
//     required String value,
//     required Color iconColor,
//     bool isLast = false,
//   }) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             children: [
//               Icon(icon, color: iconColor, size: 22),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: mediumTextBold.copyWith(
//                     fontSize: 13,
//                     color: textFieldTextColor.withAlpha(125),
//                   ),
//                 ),
//               ),
//               Text(
//                 value,
//                 style: mediumTextBold.copyWith(fontSize: 16),
//               ),
//             ],
//           ),
//         ),
//         if (!isLast) const Divider(height: 1, indent: 56),
//       ],
//     );
//   }
// }

import 'package:attandenceapp/appTheme/appColors.dart';
import 'package:attandenceapp/appTheme/appTextTheme.dart';
import 'package:attandenceapp/modules/profile_module/profile_controller.dart';
import 'package:attandenceapp/routes/appPages.dart';
import 'package:attandenceapp/utils/appextensions.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePage extends GetView<ProfileController> {
  ProfilePage({super.key});

  @override
  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor,
      appBar: AppBar(
        backgroundColor: scaffoldColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          "Profile",
          style: mediumTextBold.copyWith(color: appBarTitleTextColor),
        ),
      ),
      body: Obx(() => ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 120,
                        width: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: themeColor, width: 3),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(60),
                          child: Obx(() {
                            if (controller.profileImage.value != null) {
                              return Image.file(
                                controller.profileImage.value!,
                                fit: BoxFit.cover,
                              );
                            } else if (controller.userDetails.value.data?.userProfileImg != null) {
                              return Image.network(
                                controller.userDetails.value.data!.userProfileImg!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    "assets/images/person.jpg",
                                    fit: BoxFit.cover,
                                  );
                                },
                              );
                            } else {
                              return Image.asset(
                                "assets/images/person.jpg",
                                fit: BoxFit.cover,
                              );
                            }
                          }),
                        ),
                      ),
                      Positioned(
                        bottom: 5,
                        right: 5,
                        child: InkWell(
                          onTap: controller.showImagePickerOptions,
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: scaffoldColor,
                            ),
                            child: Icon(
                              Icons.camera_alt_outlined,
                              color: themeColor,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  16.kw,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (controller.userDetails.value.data?.firstName != null ||
                                controller.userDetails.value.data?.lastName !=
                                    null)
                            ? "${controller.userDetails.value.data!.firstName} ${controller.userDetails.value.data!.lastName}"
                            : "N/A",
                        style: mediumTextBold.copyWith(
                            fontSize: 20, color: appBarTitleTextColor),
                      ),
                      2.kh,
                      Text(
                        "App Developer",
                        style: smallTextRegular.copyWith(color: Colors.grey),
                      ),
                      5.kh,
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                              backgroundColor: themeColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10))),
                          onPressed: () {
                            // Get.toNamed(Routes.EDITPROFILE,arguments: "");
                          },
                          child: Row(
                            children: [
                              Icon(Icons.edit,color: scaffoldColor,),
                              5.kw,
                              Text(
                                "Edit Profile",
                                style: mediumTextBold.copyWith(
                                    fontSize: 15, color: scaffoldColor),
                              ),
                            ],
                          ))
                    ],
                  )
                ],
              ),

              10.kh,
              // Main info section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  // User info section
                  Text("USER INFO",
                      style: smallTextRegular.copyWith(
                          color: boxShadowColor,
                          fontWeight: FontWeight.w600)),

                  Column(
                    children: [
                      _buildProfileTile(
                        icon: Icons.person,
                        title: "Name",
                        value: (controller.userDetails.value.data?.firstName !=
                                    null ||
                                controller.userDetails.value.data?.lastName !=
                                    null)
                            ? "${controller.userDetails.value.data!.firstName} ${controller.userDetails.value.data!.lastName}"
                            : "N/A",
                        color: Colors.blueGrey,
                      ),
                      _buildProfileTile(
                        icon: Icons.business,
                        title: "Department",
                        value: (controller
                                    .userDetails.value.data?.designationName !=
                                null)
                            ? controller.userDetails.value.data!.designationName
                                .toString()
                            : "N/A",
                        color: Colors.teal,
                      ),
                      _buildProfileTile(
                        icon: Icons.email,
                        title: "Email",
                        value:
                            (controller.userDetails.value.data?.email != null)
                                ? controller.userDetails.value.data!.email
                                    .toString()
                                : "N/A",
                        color: Colors.blueAccent.shade400,
                      ),
                      _buildProfileTile(
                        icon: Icons.phone,
                        title: "Phone",
                        value:
                        (controller.userDetails.value.data?.mobileNumber != null)
                            ? controller.userDetails.value.data!.mobileNumber
                            .toString()
                            : "N/A",
                        color: Colors.indigo.shade400,
                      ),
                      _buildProfileTile(
                        icon: Icons.home_work,
                        title: "Address",
                        value:
                        (controller.userDetails.value.data?.permanentAddress != null)
                            ? controller.userDetails.value.data!.permanentAddress
                            .toString()
                            : "N/A",
                        color: Colors.brown.shade400,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Options section
                  Text("OPTIONS",
                      style: smallTextRegular.copyWith(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w600)),

                  Column(
                    children: [
                      _buildOptionTile(
                        icon: Icons.notifications,
                        title: "Notifications",
                        color: Colors.blue,
                        onTap: () {
                          // Navigate to edit profile
                        },
                      ),
                      _buildOptionTile(
                        icon: Icons.settings,
                        title: "Settings",
                        color: Colors.grey,
                        onTap: () {
                          // Navigate to settings
                        },
                      ),
                      _buildOptionTile(
                        icon: Icons.logout,
                        title: "Logout",
                        color: Colors.red,
                        onTap: () {
                          AwesomeDialog(
                            btnCancelColor: checkInBtnColor,
                            btnOkColor: checkOutBtnColor,
                            context: context,
                            dialogType: DialogType.noHeader,
                            borderSide: const BorderSide(
                              color: themeColor,
                              width: 2,
                            ),
                            width: 320,
                            buttonsBorderRadius: const BorderRadius.all(
                              Radius.circular(10),
                            ),
                            dismissOnTouchOutside: false,
                            dismissOnBackKeyPress: false,
                            headerAnimationLoop: true,
                            animType: AnimType.topSlide,
                            title: 'Logout Confirmation',
                            desc: 'Are you sure you want to logout?',
                            showCloseIcon: false,
                            btnCancelText: "Cancel",
                            btnCancelOnPress: () {
                              //Get.back();
                            },
                            btnOkText: "Logout",
                            btnOkOnPress: () {
                              Get.back();
                              controller.logoutUser();
                              Get.offAllNamed(Routes.LOGIN);
                            },
                          ).show();
                        },
                        showDivider: false,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          )),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: mediumTextBold.copyWith(
                        color: appBarTitleTextColor.withAlpha(150),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      value,
                      style: smallTextRegular.copyWith(
                        color: appBarTitleTextColor,
                        fontSize: 13,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(height: 1, color: Colors.grey.withOpacity(0.2)),
      ],
    );
  }


  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: mediumTextBold.copyWith(
                      color: appBarTitleTextColor.withAlpha(150),
                      fontSize: 13,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          Divider(height: 1, color: Colors.grey.withOpacity(0.2)),
      ],
    );
  }
}
