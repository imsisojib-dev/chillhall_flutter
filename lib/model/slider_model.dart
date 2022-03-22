class SliderModel {
  int? sliderId;
  String? image;
  String? bgImage;
  String? text;
  String? description;
  String? duration;
  String? year;
  String? price;
  String? tags;
  String? alt;
  String? status;
  String? link;

  SliderModel(
      {this.sliderId,
        this.image,
        this.bgImage,
        this.text,
        this.description,
        this.duration,
        this.year,
        this.price,
        this.tags,
        this.alt,
        this.status,
        this.link});

  SliderModel.fromJson(Map<String, dynamic> json) {
    sliderId = json['slider_id'];
    image = json['image'];
    bgImage = json['bg_image'];
    text = json['text'];
    description = json['description'];
    duration = json['duration'];
    year = json['year'];
    price = json['price'];
    tags = json['tags'];
    alt = json['alt'];
    status = json['status'];
    link = json['link'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['slider_id'] = this.sliderId;
    data['image'] = this.image;
    data['bg_image'] = this.bgImage;
    data['text'] = this.text;
    data['description'] = this.description;
    data['duration'] = this.duration;
    data['year'] = this.year;
    data['price'] = this.price;
    data['tags'] = this.tags;
    data['alt'] = this.alt;
    data['status'] = this.status;
    data['link'] = this.link;
    return data;
  }
}