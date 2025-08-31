import 'package:hive/hive.dart';

import 'package:music_app/hive_helper/fields/song_fields.dart';
import 'package:music_app/hive_helper/hive_adapters.dart';
import 'package:music_app/hive_helper/hive_types.dart';


part 'song.g.dart';


@HiveType(typeId: HiveTypes.song, adapterName: HiveAdapters.song)
class Song extends HiveObject{
	@HiveField(SongFields.id)
  final int id;
	@HiveField(SongFields.songname)
  final String songname;
	@HiveField(SongFields.artistname)
  final String artistname;
	@HiveField(SongFields.albumImagepath)
  final String albumImagepath;
	@HiveField(SongFields.audioPath)
    final String audioPath;

	@HiveField(SongFields.isLiked)
  bool isLiked;
	@HiveField(SongFields.likeCount)
  int likeCount;

  Song({
    required this.id,
    required this.songname,
    required this.artistname,
    required this.albumImagepath,
    this.isLiked = false,
    this.likeCount = 0,
    required this.audioPath
  });
}