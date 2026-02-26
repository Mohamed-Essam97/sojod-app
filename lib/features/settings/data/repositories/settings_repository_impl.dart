import '../../domain/entities/settings_entity.dart';
import '../../domain/entities/last_read_entity.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_datasource.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/utils/failures.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDatasource _datasource;

  SettingsRepositoryImpl(this._datasource);

  @override
  Future<Result<SettingsEntity>> getSettings() async {
    try {
      final s = _datasource.getSettings();
      return Success(s);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> saveSettings(SettingsEntity settings) async {
    try {
      await _datasource.saveSettings(settings);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<LastReadEntity?>> getLastRead() async {
    try {
      final l = _datasource.getLastRead();
      return Success(l);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> saveLastRead(LastReadEntity lastRead) async {
    try {
      await _datasource.saveLastRead(lastRead);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
