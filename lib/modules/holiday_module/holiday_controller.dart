import 'package:attandenceapp/data/holiday_response.dart';
import 'package:attandenceapp/networking/api_client.dart';
import 'package:attandenceapp/networking/dio_interceptor.dart';
import 'package:attandenceapp/widgets/mySnackbar.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class HolidayController extends GetxController {
  var showLoader = false.obs;
  RxList<HolidaysList> holidayList = <HolidaysList>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    print("Holiday Controller Init Called");
    await getHolidayList();
  }

  Future<void> getHolidayList() async {
    showLoader.value = true;
    var apiClient = ApiClient();
    try{
      var response = await apiClient.holidayList();
      if(response.status == true){
        holidayList.value = response.data ?? [];
        showLoader.value = false;
      }
      else{
        showLoader.value = false;
        showSnackbar("Holiday Details", response.message ?? "Something went wrong");
      }
    }on DioException catch (error){
      DioInterceptor.handleApiError(error);
    }finally{
      showLoader.value = false;
    }
  }
}
