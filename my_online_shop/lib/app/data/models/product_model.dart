class ProductModel {
  int? id;
  List<Images>? images;
  String? name;
  String? sluge;
  String? brand;
  String? marketPrice;
  String? sellingPrice;
  int? stock;
  String? description;
  String? createAt;
  int? catagory;
  bool? isFavarit;
  double? reating; // Added this line for reating property

  ProductModel({
    this.id,
    this.images,
    this.name,
    this.sluge,
    this.brand,
    this.marketPrice,
    this.sellingPrice,
    this.stock,
    this.description,
    this.createAt,
    this.catagory,
    this.isFavarit,
    this.reating, // Added this line for reating property
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(new Images.fromJson(v));
      });
    }
    name = json['name'];
    sluge = json['sluge'];
    brand = json['brand'];
    marketPrice = json['market_price'];
    sellingPrice = json['selling_price'];
    stock = json['stock'];
    description = json['description'];
    createAt = json['create_at'];
    catagory = json['catagory'];
    isFavarit = json['is_favarit'];
    reating =
        json['reating'] != null
            ? json['reating'].toDouble()
            : 0.0; // Handle reating property
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    data['name'] = this.name;
    data['sluge'] = this.sluge;
    data['brand'] = this.brand;
    data['market_price'] = this.marketPrice;
    data['selling_price'] = this.sellingPrice;
    data['stock'] = this.stock;
    data['description'] = this.description;
    data['create_at'] = this.createAt;
    data['catagory'] = this.catagory;
    data['is_favarit'] = this.isFavarit;
    data['reating'] = this.reating; // Added this line for reating property
    return data;
  }
}

class Images {
  int? id;
  String? image;
  int? name;

  Images({this.id, this.image, this.name});

  Images.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    image = json['image'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['image'] = this.image;
    data['name'] = this.name;
    return data;
  }
}
