class SampleModel {
  final String id;
  final String first_name;
  final String last_name;
  final String name;

  SampleModel({required this.id, required this.first_name, required this.last_name, required this.name});

  factory SampleModel.fromJson(Map<String, dynamic> json) {
    return SampleModel(
      id: json['id']?.toString() ?? '',
      first_name: json['first_name'] is String ? json['first_name'] : '',
      last_name: json['last_name'] is String ? json['last_name'] : '',
      name: json['name'] is String ? json['name'] : '',
    );
  }
}
