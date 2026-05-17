class ArticleModel {
  final String id;
  final String strMeal;
  final String strMealThumb;
  final String strCountry;
 

  ArticleModel({
    required this.id,
    required this.strMeal,
    required this.strMealThumb,
    required this.strCountry,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'] ?? '',
      strMeal: json['strMeal'] ?? '',
      strMealThumb: json['strMealThumb'] ?? '',
      strCountry: json['strCountry'] ?? '',

    );
  }
}