import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/app_data.dart';

class MigrationService {
  static final firestore = FirebaseFirestore.instance;

  static Future<void> migrateAllData() async {
    // MEN
    for (var item in AppData.menProducts) {
      await firestore.collection("men_products").add(item);
    }

    // WOMEN
    for (var item in AppData.womenProducts) {
      await firestore.collection("women_products").add(item);
    }

    // ACCESSORIES
    for (var item in AppData.accessoriesProducts) {
      await firestore.collection("accessories_products").add(item);
    }

    // NEW ARRIVALS
    for (var item in AppData.newArrivalProducts) {
      await firestore.collection("new_arrivals").add(item);
    }

    print("Migration Completed!");
  }
}
