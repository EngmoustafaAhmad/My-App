import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper{
    static late SharedPreferences _prefs;

    static Future<void> init() async{
        _prefs=await SharedPreferences.getInstance();
    }
//======================== global =========================//

    static Future<bool> saveData({required String key,required dynamic value}) async{
        if(value is String)return await _prefs.setString(key, value);
        if(value is int)return await _prefs.setInt(key, value);
        if(value is double)return await _prefs.setDouble(key, value);
        if(value is bool)return await _prefs.setBool(key, value);
        throw Exception("unsupported value type");
    }

    static dynamic getData({required String key}) {
        return _prefs.get(key);
    }

//======================== language =========================//

    static Future<void> saveLanguage(String language) async{
        await _prefs.setString('language', language);
    }

    static String? getLanguage() {
        return _prefs.getString('language');
    }
}
class CacheHelperKey{
    static const String themeMode='themeMode';
}