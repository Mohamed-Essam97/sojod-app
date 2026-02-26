import '../entities/settings_entity.dart';
import '../entities/last_read_entity.dart';
import '../../../../core/utils/result.dart';

abstract class SettingsRepository {
  Future<Result<SettingsEntity>> getSettings();
  Future<Result<void>> saveSettings(SettingsEntity settings);
  Future<Result<LastReadEntity?>> getLastRead();
  Future<Result<void>> saveLastRead(LastReadEntity lastRead);
}
