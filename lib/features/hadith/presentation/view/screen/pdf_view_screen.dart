import 'dart:io';
import 'dart:typed_data';

import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewScreen extends StatefulWidget {
  final String url;
  final String title;

  const PdfViewScreen({super.key, required this.url, required this.title});

  @override
  State<PdfViewScreen> createState() => _PdfViewScreenState();
}

class _PdfViewScreenState extends State<PdfViewScreen> {
  late PdfViewerController _pdfViewerController;
  Uint8List? _pdfBytes;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _pdfViewerController = PdfViewerController();
    _loadPdf();
  }

  Future<void> _loadPdf() async {
    try {
      final uri = Uri.parse(widget.url);
      final httpClient = HttpClient();
      final request = await httpClient.getUrl(uri);
      final response = await request.close();
      // this helper runs in an isolate so bytes are consolidated off main thread
      _pdfBytes = await consolidateHttpClientResponseBytes(response);
    } catch (e) {
      _error = e.toString();
    }
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (_isLoading) {
      content = const Center(child: CircularProgressIndicator());
    } else if (_error != null) {
      content = Center(child: Text('Failed to load PDF: $_error'));
    } else if (_pdfBytes != null) {
      content = SfPdfViewer.memory(
        _pdfBytes!,
        controller: _pdfViewerController,
      );
    } else {
      content = const Center(child: Text('No PDF data'));
    }

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          AppLocalizations.of(context)!.view_khotba,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF052270),
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
          ),
        ],
      ),
      body: content,
    );
  }
}
