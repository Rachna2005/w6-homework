import 'package:blabla/w6_practices/model/songs/song.dart';
import 'package:flutter/widgets.dart';

class PlayerState extends ChangeNotifier {
  Song? _currentSong;
  Song? get currentSong => _currentSong;
  void playSong(Song song) {
    _currentSong = song;
    notifyListeners();
  }

  void stop() {
    _currentSong = null;
    notifyListeners();
  }
}
