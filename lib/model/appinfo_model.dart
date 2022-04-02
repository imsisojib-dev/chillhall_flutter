class AppInfoModel {
  int? infoId;
  String? shopName;
  String? aboutUs;
  String? aboutImage;
  String? aboutAlt;
  String? footerText;
  String? privacy;
  String? refund;
  String? cancel;
  String? logo;
  String? fav;
  String? logoAlt;
  String? footerLogo;
  String? facebook;
  String? twitter;
  String? instagram;
  String? youtube;
  String? playstore;
  String? appstore;
  String? defaultMetaTitle;
  String? defaultMetaDescription;
  String? createEventText;
  String? findMyTokenText;
  String? phone;
  String? email;
  String? whatsapp;
  String? contactPageImage;
  String? howToBuyTickets;
  String? howToHostShows;

  AppInfoModel(
      {this.infoId,
        this.shopName,
        this.aboutUs,
        this.aboutImage,
        this.aboutAlt,
        this.footerText,
        this.privacy,
        this.refund,
        this.cancel,
        this.logo,
        this.fav,
        this.logoAlt,
        this.footerLogo,
        this.facebook,
        this.twitter,
        this.instagram,
        this.youtube,
        this.playstore,
        this.appstore,
        this.defaultMetaTitle,
        this.defaultMetaDescription,
        this.createEventText,
        this.findMyTokenText,
        this.phone,
        this.email,
        this.whatsapp,
        this.contactPageImage,
        this.howToBuyTickets,
        this.howToHostShows});

  AppInfoModel.fromJson(Map<String, dynamic> json) {
    infoId = json['info_id'];
    shopName = json['shop_name'];
    aboutUs = json['about_us'];
    aboutImage = json['about_image'];
    aboutAlt = json['about_alt'];
    footerText = json['footer_text'];
    privacy = json['privacy'];
    refund = json['refund'];
    cancel = json['cancel'];
    logo = json['logo'];
    fav = json['fav'];
    logoAlt = json['logo_alt'];
    footerLogo = json['footer_logo'];
    facebook = json['facebook'];
    twitter = json['twitter'];
    instagram = json['instagram'];
    youtube = json['youtube'];
    playstore = json['playstore'];
    appstore = json['appstore'];
    defaultMetaTitle = json['default_meta_title'];
    defaultMetaDescription = json['default_meta_description'];
    createEventText = json['create_event_text'];
    findMyTokenText = json['find_my_token_text'];
    phone = json['phone'];
    email = json['email'];
    whatsapp = json['whatsapp'];
    contactPageImage = json['contact_page_image'];
    howToBuyTickets = json['how_to_buy_tickets'];
    howToHostShows = json['how_to_host_shows'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['info_id'] = this.infoId;
    data['shop_name'] = this.shopName;
    data['about_us'] = this.aboutUs;
    data['about_image'] = this.aboutImage;
    data['about_alt'] = this.aboutAlt;
    data['footer_text'] = this.footerText;
    data['privacy'] = this.privacy;
    data['refund'] = this.refund;
    data['cancel'] = this.cancel;
    data['logo'] = this.logo;
    data['fav'] = this.fav;
    data['logo_alt'] = this.logoAlt;
    data['footer_logo'] = this.footerLogo;
    data['facebook'] = this.facebook;
    data['twitter'] = this.twitter;
    data['instagram'] = this.instagram;
    data['youtube'] = this.youtube;
    data['playstore'] = this.playstore;
    data['appstore'] = this.appstore;
    data['default_meta_title'] = this.defaultMetaTitle;
    data['default_meta_description'] = this.defaultMetaDescription;
    data['create_event_text'] = this.createEventText;
    data['find_my_token_text'] = this.findMyTokenText;
    data['phone'] = this.phone;
    data['email'] = this.email;
    data['whatsapp'] = this.whatsapp;
    data['contact_page_image'] = this.contactPageImage;
    data['how_to_buy_tickets'] = this.howToBuyTickets;
    data['how_to_host_shows'] = this.howToHostShows;
    return data;
  }
}