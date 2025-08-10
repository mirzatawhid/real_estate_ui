import 'package:get/get.dart';
import '../../data/models/house_model.dart';
import '../../data/repository/house_repo.dart';

class HomeController extends GetxController {
  final HouseRepository repo;

  HomeController(this.repo);

  var selectedCategory = 'House'.obs;
  var availableLocations = <String>[].obs;
  var selectedLocation = 'Jakarta'.obs;
  var housesNearYou = <HouseModel>[].obs;
  var bestForYou = <HouseModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    availableLocations.assignAll(repo.getLocations());
    housesNearYou.assignAll(repo.getHousesNearYou());
    bestForYou.assignAll(repo.getBestForYou());
  }

  void changeCategory(String category) {
    selectedCategory.value = category;
  }

  void changeLocation(String location) {
    selectedLocation.value = location;
  }
}