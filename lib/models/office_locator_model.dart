class DistributorLocator {
  String? name;
  String? officeName;
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;
  String? contactPerson;
  String? emailAddress;
  String? contactNumber;

  DistributorLocator(
      {this.name,
      this.officeName,
      this.addressLine1,
      this.addressLine2,
      this.city,
      this.state,
      this.contactPerson,
      this.emailAddress,
      this.contactNumber});

  DistributorLocator.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    officeName = json['office_name'];
    addressLine1 = json['address_line_1'];
    addressLine2 = json['address_line_2'];
    city = json['city'];
    state = json['state'];
    contactPerson = json['contact_person'];
    emailAddress = json['email_address'];
    contactNumber = json['contact_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['office_name'] = this.officeName;
    data['address_line_1'] = this.addressLine1;
    data['address_line_2'] = this.addressLine2;
    data['city'] = this.city;
    data['state'] = this.state;
    data['contact_person'] = this.contactPerson;
    data['email_address'] = this.emailAddress;
    data['contact_number'] = this.contactNumber;
    return data;
  }
}
