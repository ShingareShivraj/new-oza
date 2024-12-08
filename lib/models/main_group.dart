class ListMainGroup {
  String? name;
  String? mainGroup;
  String? image;
  String? description;

  ListMainGroup({this.name, this.mainGroup, this.image,this.description});

  ListMainGroup.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    mainGroup = json['main_group'];
    image = json['image'];
    description=json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['name'] = name;
    data['main_group'] = mainGroup;
    data['image'] = image;
    data['description']=description;
    return data;
  }
}
