class CountryModel {
  final String code;
  final String name;
  final double gdp;
  final double growth;
  final int rank;

  CountryModel({
    required this.code,
    required this.name,
    required this.gdp,
    required this.growth,
    required this.rank,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      code: json["country_code"],
      name: json['country_name'],
      gdp: (json['gdp'] as num).toDouble(),
      growth: json['growth'],
      rank: json['rank_gdp'],
    );
  }
}
