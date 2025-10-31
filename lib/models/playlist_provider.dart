import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app1/models/song.dart';

class PlaylistProvider extends ChangeNotifier {
  // playlist of songs
  final List<Song> _playlist = [
    // song 1
    Song(
      songName: "Cross",
      artistName: "Lagosta",
      albumArtImagePath: "assets/images/album_artwork_1.jpg",
      audioPath: "audio/cross.mp3",
    ),

    // song 2
    Song(
      songName: "Muddy Blunts",
      artistName: "Sucideboys",
      albumArtImagePath: "assets/images/album_artwork_2.jpg",
      audioPath: "audio/cross.mp3",
    ),

    // song 3
    Song(
      songName: "G Double O D",
      artistName: "Swag Toof",
      albumArtImagePath: "assets/images/album_artwork_3.jpg",
      audioPath: "audio/cross.mp3",
    ),
  ];

  //current song playing index
  int? _currentSongIndex;

  /*

  AUDIO PLAYER

 */
  
  //audio player
  final AudioPlayer _audioPlayer = AudioPlayer();

  //durations
  Duration _currentPosition = Duration.zero;
  Duration _totalDuration = Duration.zero;

  //contructor
  PlaylistProvider() {
    listenToDuration();
  }

  //initially not playing
  bool _isPlaying = false;

  //play the song
  void playSong(String audioPath) async {
    final String path = _playlist[_currentSongIndex!].audioPath;
    await _audioPlayer.stop(); //stop current song
    await _audioPlayer.play(AssetSource(path)); //play new song
    _isPlaying = true;
    notifyListeners();
    }

  //pause current song
  void pause() async {
    await _audioPlayer.pause();
    _isPlaying = false;
    notifyListeners();
  }

  //resume playing
  void resume() async {
    await _audioPlayer.resume();
    _isPlaying = true;
    notifyListeners();
  }

  //pause or resume
  void pauseOrResume() async {
    if (_isPlaying) {
      pause();
    } else {
      resume();
    }
    notifyListeners();
  }
  
  //seek to a specific position in the current song
  void seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  //play next song
  void playNextSong() {
    if (_currentSongIndex != null) {
      if (_currentSongIndex! < _playlist.length - 1) {
        //go to next song if it's not the last song
        _currentSongIndex = _currentSongIndex! + 1;
      } else {
        //if it's the last song, go to first song
        _currentSongIndex = 0; 
      }
    }
  }

  //play previous song
  void playPreviousSong() async {
    //if more tha 2 seconds have passed, restart the current song
    if (_currentDuration.inSeconds > 2) {
    }
      //if it's within first 2 second of the song, go to previous song
      else {
        if (_currentSongIndex ! > 0) {
          currentSongIndex = _currentSongIndex! - 1;
        } else {
          //if it's the first song, loop back to last song
          currentSongIndex = _playlist.length - 1;
      }
    }
  }

  //listen to duration
  void listenToDuration() {
  // listen for total duration
  _audioPlayer.onDurationChanged.listen((newDuration) {
      _totalDuration = newDuration;
      notifyListeners();
    });

  // listen for current duration
_audioPlayer.onPositionChanged.listen((newPosition) {
      _currentPosition = newPosition;
      notifyListeners();
    });

  // listen for song completion
  _audioPlayer.onPlayerComplete.listen((event) {
    playNextSong();
  });
  }

  // dispose audio player

  /*

  Getters

  */

  List<Song> get playlist => _playlist;
  int? get currentSongIndex => _currentSongIndex;
  bool get isPlatimg => _isPlaying;
  Duration get currentDuration => _currentPosition;
  Duration get totalDuration => _totalDuration;

  /*

  Setters

  */

  set currentSongIndex(int? newIndex) {
  // update current song index
    _currentSongIndex = newIndex;

    if (newIndex != null) {
      play(); // play the new song
    }

    // update UI
    notifyListeners();
  }
}