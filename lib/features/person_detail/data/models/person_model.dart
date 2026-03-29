/// Person model — stubbed since OPhim has no person API.
/// Actor/director info is available as strings in movie detail.
class PersonDetailModel {
  final String name;

  const PersonDetailModel({required this.name});

  factory PersonDetailModel.fromJson(Map<String, dynamic> json) {
    return PersonDetailModel(name: json['name']?.toString() ?? '');
  }
}
