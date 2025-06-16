import 'package:attandenceapp/data/leave_type_response.dart';
import 'package:attandenceapp/modules/leave_module/leave_controller.dart';
import 'package:attandenceapp/networking/api_client.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../routes/appPages.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/mySnackbar.dart';

class LeaveApplicationController extends GetxController {
  RxBool showLoader = false.obs;
  RxBool isLoading = true.obs;
  RxBool isButtonVisible = false.obs;
  RxString choosedId = ''.obs;
  RxString selectedConcern = ''.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    getAllSymptomList();
    super.onInit();
  }

  RxList<LeaveTypeData> leaveTypeData = <LeaveTypeData>[].obs;
  void updateSelectedConcern(String concern) {
    selectedConcern.value = concern;
  }

  void setButtonVisibility(bool isVisible) {
    isButtonVisible.value = isVisible;
  }

  void updateSelectedConcernId(String newId) {
    choosedId.value = newId; // This updates the observable
  }

  Future<void> callLeaveApi(
    String leaveTypeId,
    String startDate,
    String endDate,
  ) async {
    showLoader.value = true;
    String userId = await UserPref().getUserID();

    // Initialize ApiClient without Dio
    var apiClient = ApiClient();

    // Request Payload
    Map<String, dynamic> data = {
      "user_id": userId,
      "leave_type_id_FK": leaveTypeId,
      "start_date": startDate,
      "end_date": endDate,
    };

    // API Call
    await apiClient.applyLeave(data).then((value) async {
      showLoader.value = false;

      if (value.status == true) {
        // Store leave applied info in secure storage
        showSnackbar("successfully", value.message ?? "");
        Get.find<LeaveController>().getLeaveListApi();
        Get.toNamed(Routes.BOTTOMNAVIGATION, arguments: "");

        // Navigate to leave success screen with arguments

        // Show success toast with info message
      } else {
        showSnackbar("Oops", value.message ?? "Something went wrong");
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      showSnackbar("", "$error");

      // Handle API errors
      print("❌ API Error: $error");
      print("⚡ Stack Trace: $stackTrace");

      // Show error toast or dialog
    });
  }

  Future<void> getAllSymptomList() async {
    isLoading.value = true;

    var apiClient = ApiClient();
    await apiClient.leaveType().then((value) {
      print("${value}");

      if (value.status == true) {
        leaveTypeData.value = value.data!;
        print("leaveTypeData${leaveTypeData}");
      } else {
        print("else get career");
      }
      isLoading.value = false;
    }).onError((error, stackTrace) {
      print("Error: $error");
      isLoading.value = false;
    });
  }
}
