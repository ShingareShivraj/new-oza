class ListItemChildGroup {
  String? name;
  String? childGroup;
  String? image;

  ListItemChildGroup({this.name, this.childGroup, this.image});

  ListItemChildGroup.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    childGroup = json['child_group'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['child_group'] = childGroup;
    data['image'] = image;
    return data;
  }
}
