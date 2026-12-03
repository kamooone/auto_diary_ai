// 掲載画像に出す見本のデータ(英語)。個人情報なし
import 'package:auto_diary_ai/features/diary/domain/entities/diary.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/photo.dart';
import 'package:auto_diary_ai/features/location/domain/entities/timeline_item.dart';
import 'package:auto_diary_ai/features/location/domain/entities/transport_mode.dart';
import 'package:auto_diary_ai/features/memo/domain/entities/memo.dart';
import 'package:auto_diary_ai/features/share/domain/entities/shared_post.dart';
import 'package:auto_diary_ai/features/x_archive/domain/entities/x_archive_post.dart';

XArchivePost _x(String id, String text, DateTime at, [List<String> photos = const []]) => XArchivePost(
      tweetId: id,
      text: text,
      createdAt: at,
      kind: XArchivePostKind.post,
      imageFileNames: [for (final p in photos) '$p.jpg'],
      imageAspectRatios: [for (final _ in photos) 1],
      photoIds: photos,
    );

// 日時は UTC(画面では日本時間で出る)
final xPosts = <XArchivePost>[
  _x('1', 'Tried the new bakery by the station. The croissants were amazing.', DateTime.utc(2026, 11, 22, 1, 12), ['bread', 'coffee']),
  _x('2', 'The sunset was so beautiful that I had to stop.', DateTime.utc(2026, 11, 20, 8, 3), ['sunset']),
  _x('3', 'Up early for a morning walk. The air felt great.', DateTime.utc(2026, 11, 17, 22, 41)),
  _x('4', 'Went to the park nearby this weekend. The autumn leaves were at their best.', DateTime.utc(2026, 11, 15, 5, 20)),
  _x('5', 'Started a new book at the cafe by the station.', DateTime.utc(2025, 11, 20, 5, 25), ['coffee', 'book']),
  _x('6', 'Rainy today. Stayed home and watched movies.', DateTime.utc(2024, 11, 20, 11, 40)),
  _x('7', 'A slow day at the park under the autumn leaves.', DateTime.utc(2023, 11, 20, 3, 10), ['autumn']),
];

final memos = [
  Memo(text: 'The autumn leaves in the park were at their peak.', createdAt: DateTime(2026, 11, 20, 9, 30), photoIds: const ['autumn']),
  Memo(text: 'Read quietly at the cafe by the station.', createdAt: DateTime(2026, 11, 20, 12, 20), photoIds: const ['coffee', 'book']),
  Memo(text: 'Went for a light run. Nice breeze.', createdAt: DateTime(2026, 11, 15, 21, 5)),
  Memo(text: 'Morning coffee. Sunny today.', createdAt: DateTime(2026, 11, 15, 8, 30)),
];

Diary _diary(int day, String title, {bool ai = false, String? photo}) => Diary(
      id: day,
      date: DateTime(2026, 11, day, 9),
      title: title,
      content: '',
      isAiGenerated: ai,
      photoIds: photo == null ? const [] : [photo],
      createdAt: DateTime(2026, 11, day, 9),
    );

final diaries = [
  _diary(20, 'A walk to see the autumn leaves', ai: true, photo: 'autumn'),
  _diary(19, 'Bakery run between work', ai: true, photo: 'bread'),
  _diary(18, 'Early to bed'),
  _diary(17, 'Lunch with an old friend', ai: true, photo: 'lunch'),
  _diary(16, 'Reading at the library', photo: 'book'),
  _diary(15, 'Morning run and shopping', ai: true, photo: 'green'),
  _diary(14, 'Off to the movies', photo: 'bokeh'),
  _diary(12, 'Found a new cafe', ai: true, photo: 'coffee'),
  _diary(10, 'A lazy rainy day'),
  _diary(8, 'Day trip to the sea', ai: true, photo: 'green'),
  _diary(5, 'A short run after work'),
  _diary(3, 'Museum with the family', ai: true, photo: 'book'),
];

final day = DateTime(2026, 11, 20);

final stays = <TimelineItem>[
  Stay(start: DateTime(2026, 11, 20, 0, 1), end: DateTime(2026, 11, 20, 8, 59), latitude: 35.72, longitude: 139.70, placeName: 'Swallow Guesthouse', isPlaceNameEdited: true),
  Move(start: DateTime(2026, 11, 20, 8, 59), end: DateTime(2026, 11, 20, 9, 21), distanceMeters: 1800, transport: TransportMode.walk),
  Stay(start: DateTime(2026, 11, 20, 9, 21), end: DateTime(2026, 11, 20, 11, 30), latitude: 35.71, longitude: 139.69, placeName: 'Central Park', estimatedPlaceName: 'Central Park'),
];

final photos = [
  Photo(id: 'autumn', createdAt: DateTime(2026, 11, 20, 9, 10), width: 800, height: 800),
  Photo(id: 'coffee', createdAt: DateTime(2026, 11, 20, 10, 5), width: 800, height: 800),
  Photo(id: 'bread', createdAt: DateTime(2026, 11, 20, 12, 30), width: 800, height: 800),
];

final posts = [
  SharedPost(url: 'https://x.com/example/status/1', text: 'The autumn leaves were beautiful.', receivedAt: DateTime(2026, 11, 20, 9, 40)),
  SharedPost(url: 'https://x.com/example/status/2', text: 'A short break at the cafe.', receivedAt: DateTime(2026, 11, 20, 12, 40)),
];

const resultTitle = 'Autumn leaves and a cafe break';
const resultBody = 'I got up a little later than usual and walked to Central Park.\n\n'
    'The autumn leaves were at their peak, and I took lots of photos. I sat on a bench and watched them sway in the wind.\n\n'
    'Before noon, I moved to the cafe by the station. By the window, I read slowly over a warm cup of coffee.\n\n'
    'Doing nothing felt like the greatest luxury of all.';
