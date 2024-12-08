class Notification {
  String? name;
  String? subject;
  String? description;
  String? creation;

  Notification({this.name, this.subject, this.description, this.creation});

  Notification.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    subject = json['subject'];
    description = json['description'];
    creation = json['creation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = name;
    data['subject'] = subject;
    data['description'] = description;
    data['creation'] = creation;
    return data;
  }
}
