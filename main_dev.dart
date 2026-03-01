import 'package:provider/provider.dart';
import 'package:nested/nested.dart';

import 'main_common.dart';

import 'data/repositories/songs/song_repository.dart';
import 'data/repositories/songs/song_repository_mock.dart';

import 'data/repositories/songs/app_setting_repository.dart';
import 'data/repositories/songs/app_setting_repo_mock.dart';

import 'ui/states/settings_state.dart';
import 'ui/states/player_state.dart';


List<SingleChildWidget> get devProviders {
  return [
    Provider<SongRepository>(create: (_) => SongRepositoryMock()),

    Provider<AppSettingRepository>(create: (_) => AppSettingRepoMock()),

    ChangeNotifierProvider<AppSettingsState>(
      create: (context) => AppSettingsState(context.read<AppSettingRepository>())..start()
    ),

    ChangeNotifierProvider<PlayerState>(create: (_) => PlayerState()),
  ];
}

void main() {
  mainCommon(devProviders);
}
