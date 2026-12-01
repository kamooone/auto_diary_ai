import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/isar_provider.dart';
import '../../data/datasources/gps_location_datasource.dart';
import '../../data/datasources/isar_location_datasource.dart';
import '../../data/datasources/isar_place_candidate_cache.dart';
import '../../data/datasources/recording_state_datasource.dart';
import '../../data/repositories/activity_repository_impl.dart';
import '../../data/repositories/location_repository_impl.dart';
import '../../data/repositories/osm_place_search_repository_impl.dart';
import '../../data/repositories/place_name_repository_impl.dart';
import '../../data/repositories/recording_pause_repository_impl.dart';
import '../../data/repositories/registered_place_repository_impl.dart';
import '../../data/repositories/timeline_edit_repository_impl.dart';
import '../../data/repositories/timeline_snapshot_repository_impl.dart';
import '../../domain/repositories/activity_repository.dart';
import '../../domain/repositories/location_repository.dart';
import '../../domain/repositories/place_name_repository.dart';
import '../../domain/repositories/place_search_repository.dart';
import '../../domain/repositories/recording_pause_repository.dart';
import '../../domain/repositories/registered_place_repository.dart';
import '../../domain/repositories/timeline_edit_repository.dart';
import '../../domain/repositories/timeline_snapshot_repository.dart';
import '../../domain/usecases/get_latest_location_usecase.dart';
import '../../domain/usecases/get_locations_by_date_usecase.dart';
import '../../domain/usecases/get_place_candidates_usecase.dart';
import '../../domain/usecases/get_timeline_by_date_usecase.dart';
import '../../domain/usecases/start_location_tracking_usecase.dart';
import '../../domain/usecases/delete_timeline_item_usecase.dart';
import '../../domain/usecases/update_move_transport_usecase.dart';
import '../../domain/usecases/update_stay_place_name_usecase.dart';
import '../../../../core/language/app_language_provider.dart';

///--------------------------------------
/// DataSources
///--------------------------------------

final gpsLocationDataSourceProvider =
Provider<GpsLocationDataSource>((ref) {

  return GpsLocationDataSource();

});

final isarLocationDataSourceProvider =
Provider<IsarLocationDataSource>((ref) {

  return IsarLocationDataSource(
    ref.watch(isarProvider),
  );

});

final recordingStateDataSourceProvider =
Provider<RecordingStateDataSource>((ref) {

  return RecordingStateDataSource();

});

///--------------------------------------
/// Repository
///--------------------------------------

final locationRepositoryProvider =
Provider<LocationRepository>((ref) {

  return LocationRepositoryImpl(
    gps: ref.watch(gpsLocationDataSourceProvider),
    local: ref.watch(isarLocationDataSourceProvider),
    recordingState: ref.watch(recordingStateDataSourceProvider),
  );

});

final placeNameRepositoryProvider =
Provider<PlaceNameRepository>((ref) {

  return PlaceNameRepositoryImpl(
    ref.watch(isarProvider),
    // 地名は、アプリの言語で書く
    language: () => ref.read(appLanguageProvider),
  );

});

// 施設の情報源。将来、別の情報源に切り替える場合はここで実装を差し替える
final placeSearchRepositoryProvider =
Provider<PlaceSearchRepository>((ref) {

  return OsmPlaceSearchRepositoryImpl(
    cache: IsarPlaceCandidateCache(
      ref.watch(isarProvider),
    ),
    // 施設の名前と種類は、アプリの言語で書く
    language: () => ref.read(appLanguageProvider),
  );

});

final activityRepositoryProvider =
Provider<ActivityRepository>((ref) {

  return ActivityRepositoryImpl(
    ref.watch(isarProvider),
  );

});

final timelineSnapshotRepositoryProvider =
Provider<TimelineSnapshotRepository>((ref) {

  return TimelineSnapshotRepositoryImpl(
    ref.watch(isarProvider),
  );

});

final registeredPlaceRepositoryProvider =
Provider<RegisteredPlaceRepository>((ref) {

  return RegisteredPlaceRepositoryImpl(
    ref.watch(isarProvider),
  );

});

final timelineEditRepositoryProvider =
Provider<TimelineEditRepository>((ref) {

  return TimelineEditRepositoryImpl(
    ref.watch(isarProvider),
  );

});

final recordingPauseRepositoryProvider =
Provider<RecordingPauseRepository>((ref) {

  return RecordingPauseRepositoryImpl(
    ref.watch(recordingStateDataSourceProvider),
  );

});

///--------------------------------------
/// UseCases
///--------------------------------------

final startLocationTrackingUseCaseProvider =
Provider((ref) {

  return StartLocationTrackingUseCase(
    ref.watch(locationRepositoryProvider),
  );

});

final getLocationsByDateUseCaseProvider =
Provider((ref) {

  return GetLocationsByDateUseCase(
    ref.watch(locationRepositoryProvider),
  );

});

final getLatestLocationUseCaseProvider =
Provider((ref) {

  return GetLatestLocationUseCase(
    ref.watch(locationRepositoryProvider),
  );

});

final getTimelineByDateUseCaseProvider =
Provider((ref) {

  return GetTimelineByDateUseCase(
    repository: ref.watch(locationRepositoryProvider),
    placeNameRepository: ref.watch(placeNameRepositoryProvider),
    timelineEditRepository: ref.watch(timelineEditRepositoryProvider),
    placeSearchRepository: ref.watch(placeSearchRepositoryProvider),
    activityRepository: ref.watch(activityRepositoryProvider),
    timelineSnapshotRepository: ref.watch(timelineSnapshotRepositoryProvider),
    recordingPauseRepository: ref.watch(recordingPauseRepositoryProvider),
    registeredPlaceRepository: ref.watch(registeredPlaceRepositoryProvider),
  );

});

final updateStayPlaceNameUseCaseProvider =
Provider((ref) {

  return UpdateStayPlaceNameUseCase(
    ref.watch(timelineEditRepositoryProvider),
    ref.watch(registeredPlaceRepositoryProvider),
  );

});

final updateMoveTransportUseCaseProvider =
Provider((ref) {

  return UpdateMoveTransportUseCase(
    ref.watch(timelineEditRepositoryProvider),
  );

});

final deleteTimelineItemUseCaseProvider =
Provider((ref) {

  return DeleteTimelineItemUseCase(
    ref.watch(locationRepositoryProvider),
    ref.watch(timelineEditRepositoryProvider),
  );

});

final getPlaceCandidatesUseCaseProvider =
Provider((ref) {

  return GetPlaceCandidatesUseCase(
    ref.watch(placeSearchRepositoryProvider),
    ref.watch(registeredPlaceRepositoryProvider),
  );

});