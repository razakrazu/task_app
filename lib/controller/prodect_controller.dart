
import 'package:e_commerce_app/api_sarvice/api_sarvice.dart';
import 'package:e_commerce_app/model/prodect_model.dart';
import 'package:get/get.dart';

class PhotosController extends GetxController {
  var isLoading = true.obs;
  var photos = <PhotoModel>[].obs;

  @override
  void onInit() {
    loadPhotos();
    super.onInit();
  }

  void loadPhotos() async {
    try {
      isLoading(true);
      final result = await ApiService.fetchPhotos();
      photos.assignAll(result);
    } catch (e) {
      Get.snackbar("Error", "chech your code");
    } finally {
      isLoading(false);
    }
  }
}
