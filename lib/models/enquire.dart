class MobileAppEnquire {
  String? name;
  String? owner;
  String? modifiedBy;
  int? docstatus;
  int? idx;
  String? namingSeries;
  String? partyName;
  String? emailId;
  String? attachment;
  String? mobileNo;
  String? country;
  String? state;
  String? city;
  String? pinCode;
  String? date;
  String? comment;
  String? doctype;
  List<Item>? items;

  MobileAppEnquire(
      {this.name,
      this.owner,
      this.modifiedBy,
      this.docstatus,
      this.idx,
      this.namingSeries,
      this.partyName,
      this.emailId,
      this.mobileNo,
      this.country,
      this.state,
      this.attachment,
      this.city,
      this.pinCode,
      this.date,
      this.comment,
      this.doctype,
      this.items});

  MobileAppEnquire.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    modifiedBy = json['modified_by'];
    docstatus = json['docstatus'];
    idx = json['idx'];
    namingSeries = json['naming_series'];
    partyName = json['party_name'];
    emailId = json['email_id'];
    mobileNo = json['mobile_no'];
    country = json['country'];
    state = json['state'];
    attachment = json['attachment'];
    city = json['city'];
    pinCode = json['pin_code'];
    date = json['date'];
    comment = json['comment'];
    doctype = json['doctype'];
    if (json['items'] != null) {
      items = <Item>[];
      json['items'].forEach((v) {
        items!.add(new Item.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = name;
    data['owner'] = owner;
    data['modified_by'] = modifiedBy;
    data['docstatus'] = docstatus;
    data['idx'] = idx;
    data['naming_series'] = namingSeries;
    data['party_name'] = partyName;
    data['email_id'] = emailId;
    data['mobile_no'] = mobileNo;
    data['country'] = country;
    data['state'] = state;
    data['attachment'] = attachment;
    data['city'] = city;
    data['pin_code'] = pinCode;
    data['date'] = date;
    data['comment'] = comment;
    data['doctype'] = doctype;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Item {
  String? name;
  String? mainGroup;
  String? image;
  String? itemCode;
  String? itemName;
  bool? selected;
  double? qty;
  double? length;
  double? size;
  double? sizeInch;
  String? sdr;
  String? subGroup;
  String? itemGroup;

  Item(
      {this.name,
      this.mainGroup,
      this.image,
      this.itemCode,
      this.itemName,
      this.selected,
      this.length,
      this.size,
      this.qty,
      this.sizeInch,
      this.sdr,
      this.subGroup,
      this.itemGroup});

  Item.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    mainGroup = json['main_group'];
    image = json['image'];
    itemCode = json['item_code'];
    itemName = json['item_name'];
    length = json['length'];
    qty = json['qty'];
    size = json['size'];
    sizeInch = json['size_inch'];
    sdr = json['name_sdr'];
    subGroup = json['sub_group'];
    itemGroup = json['item_group'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['main_group'] = mainGroup;
    data['image'] = image;
    data['item_code'] = itemCode;
    data['item_name'] = itemName;
    data['length'] = length;
    data['qty'] = qty;
    data['size'] = size;
    data['size_inch'] = sizeInch;
    data['name_sdr'] = sdr;
    data['sub_group'] = subGroup;
    data['item_group'] = itemGroup;
    return data;
  }
}
