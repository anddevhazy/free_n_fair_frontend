import 'dart:io';

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:free_n_fair/pages/analysis_result_page.dart';
import 'package:free_n_fair/services/api_service.dart';
import 'package:provider/provider.dart';

class UploadPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final apiService = Provider.of<ApiService>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Upload Dataset')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            try {
              final result = await FilePicker.platform.pickFiles(
                allowedExtensions: ['csv', 'json'],
                type: FileType.custom,
              );
              if (result != null) {
                final file = result.files.single;
                final fileId = await apiService.uploadDataset(File(file.path!));
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AnalysisResultPage(fileId: fileId),
                  ),
                );
              }
            } catch (e) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Upload failed: $e')));
            }
          },
          child: Text('Select CSV/JSON File'),
        ),
      ),
    );
  }
}
