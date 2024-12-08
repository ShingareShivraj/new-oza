class ListItemGroup {
  String? name;
  String? itemGroup;
  String? image;

  ListItemGroup({this.name, this.itemGroup, this.image});

  ListItemGroup.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    itemGroup = json['item_group'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['item_group'] = itemGroup;
    data['image'] = image;
    return data;
  }
}
