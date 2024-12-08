class ListItemSubGroup {
  String? name;
  String? subGroup;
  String? image;

  ListItemSubGroup({this.name, this.subGroup, this.image});

  ListItemSubGroup.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    subGroup = json['sub_group'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['sub_group'] = subGroup;
    data['image'] = image;
    return data;
  }
}
