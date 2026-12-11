import 'package:meatzo/core/errror/exeptions/exeptions.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class PincodeLocalDataSource {
  Future<void> savePincode(String pincode);
  String? getSavedPincode();
}

class PincodeLocalDataSourceImpl implements PincodeLocalDataSource {
  SharedPreferences sharedPreferences;
  PincodeLocalDataSourceImpl(this.sharedPreferences);

  @override
  String? getSavedPincode() {
    return sharedPreferences.getString("selected_pincode");
  }

  @override
  Future<void> savePincode(String pincode) async {
    final isSaved =
        await sharedPreferences.setString("selected_pincode", pincode);
    if (!isSaved) {
      throw const CacheException();
    }
  }
}
