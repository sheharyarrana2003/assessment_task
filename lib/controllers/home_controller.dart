import 'package:get/get.dart';
import '../models/project_model.dart';
import '../services/api_service.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var projectItem = ProjectItem(
    id: '',
    status: '',
    title: '',
    location: Location(city: '', country: ''),
    projectType: '',
    buildingType: '',
    projectPrice: '',
    priceUnit: '',
    totalUnits: 0,
    unitPrice: '',
    coverImageUrls: [],
    publishedAt: '',
    unitsSold: 0,
  ).obs;

  @override
  void onInit() {
    fetchProjectData();
    super.onInit();
  }

  Future<void> fetchProjectData() async {
    try {
      isLoading(true);
      final response = await ApiService().fetchProject();
      if (response.data.items.isNotEmpty) {
        projectItem.value = response.data.items[0];
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading(false);
    }
  }
}