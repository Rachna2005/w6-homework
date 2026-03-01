import '../../../model/settings/app_settings.dart';
import 'app_setting_repository.dart';

class AppSettingRepoMock implements AppSettingRepository {
  AppSettings _settings = AppSettings(themeColor: ThemeColor.blue);
  @override
  Future<AppSettings> load() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _settings;
  }

  @override
  Future<void> save(AppSettings settings) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _settings = settings;
  }
}
