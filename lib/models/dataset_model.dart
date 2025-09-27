class DatasetModel {
  final String voterId;
  final String candidate;
  final int votes;
  final String timestamp;

  DatasetModel({
    required this.voterId,
    required this.candidate,
    required this.votes,
    required this.timestamp,
  });

  factory DatasetModel.fromJson(Map<String, dynamic> json) {
    return DatasetModel(
      voterId: json['voterId'],
      candidate: json['candidate'],
      votes: int.parse(json['votes'].toString()),
      timestamp: json['timestamp'],
    );
  }
}
