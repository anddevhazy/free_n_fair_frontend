import 'package:flutter/material.dart';
import 'package:free_n_fair/pages/cid_verification_page.dart';
import 'package:free_n_fair/pages/upload_page.dart';
import 'package:free_n_fair/services/api_service.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final apiService = Provider.of<ApiService>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Election Integrity Analyzer')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                try {
                  await apiService.login('admin', 'hackathon');
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => UploadPage()),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Login failed')));
                }
              },
              child: Text('Upload Election Data'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CidVerificationPage()),
                );
              },
              child: Text('Verify with CID'),
            ),
          ],
        ),
      ),
    );
  }
}
