import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class VideoDownloadService {
  final YoutubeExplode _yt = YoutubeExplode();

  /// Gets the best muxed stream URL for a YouTube video.
  Future<MuxedStreamInfo?> _getBestStream(String videoId) async {
    try {
      final manifest = await _yt.videos.streamsClient.getManifest(videoId);
      if (manifest.muxed.isEmpty) return null;
      final streams = manifest.muxed.toList();
      streams.sort((a, b) => b.videoQuality.index.compareTo(a.videoQuality.index));
      return streams.first;
    } catch (e) {
      debugPrint('Error getting stream: $e');
      return null;
    }
  }

  /// Downloads a video and returns the local file path.
  Future<String?> downloadVideo(
    String videoId,
    String title, {
    void Function(double)? onProgress,
    bool isTemporary = true,
  }) async {
    try {
      // 1. Request storage permission if saving permanently
      if (!isTemporary) {
        final granted = await _requestStoragePermission();
        if (!granted) {
          debugPrint('Storage permission denied by user');
          return null;
        }
      }

      // 2. Get best stream
      debugPrint('Fetching stream for video ID: $videoId');
      
      final streamInfo = await _getBestStream(videoId);
      if (streamInfo == null) {
        debugPrint('No muxed stream found');
        return null;
      }
      final downloadUrl = streamInfo.url.toString();
      debugPrint('Stream URL fetched: $downloadUrl');

      // 3. Determine save path
      // ALWAYS download to temporary directory first for reliability
      final Directory dir = await getTemporaryDirectory();
      
      final String safeTitle = title.replaceAll(RegExp(r'[^\w\s]+'), '');
      final fileName = "${safeTitle.isNotEmpty ? safeTitle : 'video'}_${DateTime.now().millisecondsSinceEpoch}.mp4";
      final savePath = "${dir.path}/$fileName";
      debugPrint('Downloading to temporary path: $savePath');

      // 4. Download with Progress Tracking
      try {
        final file = File(savePath);
        final IOSink output = file.openWrite();
        final stream = _yt.videos.streamsClient.get(streamInfo);
        
        final totalSize = streamInfo.size.totalBytes;
        int count = 0;

        await for (final data in stream) {
          count += data.length;
          output.add(data);
          if (onProgress != null) {
            onProgress(count / totalSize);
          }
        }
        
        await output.close();
        debugPrint('Download to temp file finished successfully');

        // 5. If permanent save, move to Downloads folder
        if (!isTemporary) {
          final destPath = await _moveToDownloads(savePath, fileName);
          if (destPath != null) {
            debugPrint('Video saved to Downloads: $destPath');
            try { await file.delete(); } catch (_) {}
            return destPath;
          } else {
            // If move fails, keep the temp file as fallback
            debugPrint('Could not move to Downloads, returning temp path');
            return savePath;
          }
        }

        return savePath;
      } catch (e) {
        debugPrint('Download attempt failed: $e');
        rethrow;
      }
    } catch (e, stack) {
      debugPrint('Download Service Exception: $e');
      debugPrint('Stack trace: $stack');
      return null;
    }
  }

  /// Requests storage permission gracefully handling Android version.
  Future<bool> _requestStoragePermission() async {
    if (!Platform.isAndroid) return true;
    
    int sdkInt = 0;
    try {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      sdkInt = androidInfo.version.sdkInt;
    } catch (e) {
      debugPrint('Failed to get Android version: $e');
    }

    if (sdkInt >= 33) {
      return await Permission.videos.request().isGranted;
    } else if (sdkInt > 0) {
      return await Permission.storage.request().isGranted;
    } else {
      // Fallback if unable to determine SDK int
      var result = await Permission.storage.request();
      if (result.isGranted) return true;
      result = await Permission.videos.request();
      return result.isGranted;
    }
  }

  /// Moves a file to the public Downloads directory.
  Future<String?> _moveToDownloads(String sourcePath, String fileName) async {
    try {
      Directory? destDir;
      if (Platform.isAndroid) {
        destDir = Directory('/storage/emulated/0/Download');
        if (!await destDir.exists()) {
          destDir = await getExternalStorageDirectory();
        }
      } else {
        destDir = await getApplicationDocumentsDirectory();
      }
      if (destDir == null) return null;
      final destPath = '${destDir.path}/$fileName';
      final sourceFile = File(sourcePath);
      await sourceFile.copy(destPath);
      return destPath;
    } catch (e) {
      debugPrint('Error moving to downloads: $e');
      return null;
    }
  }

  /// Shares a video as a file.
  Future<void> shareVideoFile(String videoId, String title, void Function(double)? onProgress) async {
    final path = await downloadVideo(videoId, title, onProgress: onProgress, isTemporary: true);
    if (path != null) {
      await Share.shareXFiles([XFile(path)], text: title);
    }
  }

  void dispose() {
    _yt.close();
  }
}
