import 'package:hive/hive.dart';
import 'package:music_app/music/models/song.dart';

void registerAdapters() {
	Hive.registerAdapter(SongAdapter());
}
