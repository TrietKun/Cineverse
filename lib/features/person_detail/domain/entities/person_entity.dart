/// Person detail entity — stubbed since OPhim has no person API.
///
/// Actor/director names are available as plain strings in movie detail.
class PersonDetail {
  final String name;
  final List<String> alsoKnownAs;

  const PersonDetail({
    required this.name,
    this.alsoKnownAs = const [],
  });
}
