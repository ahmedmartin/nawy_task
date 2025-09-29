class Developer {
  int id;
  String name;
  String slug;
  String logoPath;

  Developer({required this.id, required this.name, required this.slug, required this.logoPath});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    data['slug'] = slug;
    data['logo_path'] = logoPath;
    return data;
  }
}