import 'package:flutter/material.dart';
import 'package:free_n_fair/models/dataset_model.dart';
import 'package:free_n_fair/models/report_model.dart';
import 'package:free_n_fair/services/api_service.dart';
import 'package:provider/provider.dart';

class CidVerificationPage extends StatefulWidget {
  @override
  _CidVerificationPageState createState() => _CidVerificationPageState();
}

class _CidVerificationPageState extends State<CidVerificationPage> {
  final _cidController = TextEditingController();
  Map<String, dynamic>? data;

  void _verifyCID() async {
    try {
      final apiService = Provider.of<ApiService>(context, listen: false);
      data = await apiService.verifyByCID(_cidController.text);
      setState(() {});
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Verification failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Verify with CID')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cidController,
              decoration: InputDecoration(labelText: 'Enter CID'),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _verifyCID, child: Text('Verify')),
            if (data != null) ...[
              SizedBox(height: 20),
              Text(
                'Dataset',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: DataTable(
                    columns: [
                      DataColumn(label: Text('Voter ID')),
                      DataColumn(label: Text('Candidate')),
                      DataColumn(label: Text('Votes')),
                      DataColumn(label: Text('Timestamp')),
                    ],
                    rows:
                        (data!['dataset'] as List).map((e) {
                          final record = DatasetModel.fromJson(e);
                          return DataRow(
                            color: MaterialStateProperty.all(Colors.green[100]),
                            cells: [
                              DataCell(Text(record.voterId)),
                              DataCell(Text(record.candidate)),
                              DataCell(Text(record.votes.toString())),
                              DataCell(Text(record.timestamp)),
                            ],
                          );
                        }).toList(),
                  ),
                ),
              ),
              Text(
                'Report',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'Total Records: ${ReportModel.fromJson(data!['report']).totalRecords}',
              ),
              Text(
                'Anomalies Detected: ${ReportModel.fromJson(data!['report']).anomaliesDetected}',
              ),
            ],
          ],
        ),
      ),
    );
  }
}
