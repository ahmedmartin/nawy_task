class PropertyType {
  int id;
  String name;
  int manualRanking;

  PropertyType({required this.id, required this.name, required this.manualRanking,});

   Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['manual_ranking'] =manualRanking;
    return data;
  }
}