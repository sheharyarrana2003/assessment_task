class ProjectResponse {
  final ProjectData data;
  final int status;

  ProjectResponse({required this.data, required this.status});

  factory ProjectResponse.fromJson(Map<String, dynamic> json) {
    return ProjectResponse(
      data: ProjectData.fromJson(json['data']),
      status: json['status'],
    );
  }
}

class ProjectData {
  final List<ProjectItem> items;
  final int page;
  final int pageSize;
  final int status;

  ProjectData({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.status,
  });

  factory ProjectData.fromJson(Map<String, dynamic> json) {
    var itemsJson = json['items'] as List;
    List<ProjectItem> items = itemsJson.map((item) => ProjectItem.fromJson(item)).toList();

    return ProjectData(
      items: items,
      page: json['page'],
      pageSize: json['page_size'],
      status: json['status'],
    );
  }
}

class ProjectItem {
  final String id;
  final String status;
  final String title;
  final Location location;
  final String projectType;
  final String buildingType;
  final String projectPrice;
  final String priceUnit;
  final int totalUnits;
  final String unitPrice;
  final List<String> coverImageUrls;
  final String publishedAt;
  final int unitsSold;

  ProjectItem({
    required this.id,
    required this.status,
    required this.title,
    required this.location,
    required this.projectType,
    required this.buildingType,
    required this.projectPrice,
    required this.priceUnit,
    required this.totalUnits,
    required this.unitPrice,
    required this.coverImageUrls,
    required this.publishedAt,
    required this.unitsSold,
  });

  factory ProjectItem.fromJson(Map<String, dynamic> json) {
    return ProjectItem(
      id: json['_id'],
      status: json['status'],
      title: json['title'],
      location: Location.fromJson(json['location']),
      projectType: json['projectType'],
      buildingType: json['buildingType'],
      projectPrice: json['projectPrice'],
      priceUnit: json['priceUnit'],
      totalUnits: json['totalUnits'],
      unitPrice: json['unitPrice'],
      coverImageUrls: List<String>.from(json['coverImageUrls'] ?? []),
      publishedAt: json['published_at'],
      unitsSold: json['unitsSold'],
    );
  }
}

class Location {
  final String city;
  final String country;

  Location({required this.city, required this.country});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      city: json['city'],
      country: json['country'],
    );
  }
}