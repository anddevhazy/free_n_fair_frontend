import 'package:flutter/material.dart';
import 'package:free_n_fair/models/report_model.dart';
import 'package:free_n_fair/services/api_service.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

class AnalysisResultPage extends StatefulWidget {
  final String fileId;
  const AnalysisResultPage({super.key, required this.fileId});

  @override
  _AnalysisResultPageState createState() => _AnalysisResultPageState();
}

class _AnalysisResultPageState extends State<AnalysisResultPage> {
  ReportModel? report;
  String? cid;

  @override
  void initState() {
    super.initState();
    _analyzeDataset();
  }

  void _analyzeDataset() async {
    try {
      final apiService = Provider.of<ApiService>(context, listen: false);
      report = await apiService.analyzeDataset(widget.fileId);
      setState(() {});
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Analysis failed: $e')));
    }
  }

  void _storeOnFilecoin() async {
    try {
      final apiService = Provider.of<ApiService>(context, listen: false);
      cid = await apiService.storeOnFilecoin(
        widget.fileId,
        'report_${widget.fileId}',
      );
      setState(() {});
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Stored on Filecoin: $cid')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Storage failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Analysis Results')),
      body:
          report == null
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Summary',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('Total Records: ${report!.totalRecords}'),
                      Text('Anomalies Detected: ${report!.anomaliesDetected}'),
                      Text('Timestamp: ${report!.timestamp}'),
                      SizedBox(height: 20),
                      Text(
                        'Anomalies',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      DataTable(
                        columns: [
                          DataColumn(label: Text('Voter ID')),
                          DataColumn(label: Text('Candidate')),
                          DataColumn(label: Text('Votes')),
                          DataColumn(label: Text('Timestamp')),
                        ],
                        rows:
                            report!.anomalyDetails.map((data) {
                              return DataRow(
                                color: MaterialStateProperty.all(
                                  Colors.red[100],
                                ),
                                cells: [
                                  DataCell(Text(data.voterId)),
                                  DataCell(Text(data.candidate)),
                                  DataCell(Text(data.votes.toString())),
                                  DataCell(Text(data.timestamp)),
                                ],
                              );
                            }).toList(),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _storeOnFilecoin,
                        child: Text('Save to Filecoin'),
                      ),
                      if (cid != null) ...[
                        SizedBox(height: 20),
                        Text('Filecoin CID: $cid'),
                        ElevatedButton(
                          onPressed: () async {
                            await Clipboard.setData(ClipboardData(text: cid!));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('CID copied')),
                            );
                          },
                          child: Text('Copy CID'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
    );
  }
}
