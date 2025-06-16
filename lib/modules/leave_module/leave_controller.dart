import 'package:attandenceapp/data/leave_list_response.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../networking/api_client.dart';
import '../../utils/user_preferences.dart';

class LeaveController extends GetxController {
  RxBool isLoading = true.obs;
  RxList<LeaveListData> leaveListData = <LeaveListData>[].obs;
  var userId;
@override
  void onInit() {
    super.onInit();
    print("onInit Called of leavePage");
    getLeaveListApi();
  }

  // @override
  // void onInit() {
  //   super.onInit();
  //   getLeaveListApi();
  // }

  Future<void> getLeaveListApi() async {
    print("call getLeaveListApi");

    isLoading.value = true;
    userId = await UserPref().getUserID();

    print("call getLeaveListApi");

    var apiClient = ApiClient();
    await apiClient.getLeaveList(userId).then((value) {
      print("${value}");

      if (value.status == true) {
        leaveListData.value = value.data!;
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
