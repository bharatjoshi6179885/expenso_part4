import '../../data/Local/Model/cat_model.dart';

class AppConstants{

  ///imagePath
  static const String img_coffee = "assets/icons/latte-art.png";
  static const String img_Fast_Food = "assets/icons/Fast-Food.png";
  static const String img_traval = "assets/icons/Taxi.png";
  static const String img_snack_party = "assets/icons/snack.png";
  static const String img_shopping = "assets/icons/Shopping.png";
  static const String img_movie = "assets/icons/movie.png";
  static const String img_restaurant = "assets/icons/restaurant.png";
  static const String img_wallet_solide = "assets/icons/solide_wallet.png";
  static const String img_wallet_black_in_withe = "assets/icons/black_in_white_wallet.png";
  static const String img_3d_wallet ="assets/icons/wallet_3d.png";
  static const String img_wallet = "assets/icons/wallet.png";

  ///prefs
  static const String pref_user_id = "pref_user_id";


  static const String dbName ="expensoDB.db";
  static const String expTable = "espense";


  ///Columns
  static const String columnExpId = "e_id";
  static const String columnExpTitle = "e_title";
  static const String columnExpDesc = "e_desc";
  static const String columnExpAmt = "e_amt";
  static const String columnExpBal = "e_bal";
  static const String columnExpType = "e_type";
  static const String columnExpCatId = "e_cat_id";
  static const String columnExpCreatedAt = "e_created_at";


  static const String userTable = "user";
  ///Columns
  static const String columnUserId = "u_id";
  static const String columnUserName = "u_name";
  static const String columnUserEmail = "u_Email";
  static const String columnUserMobNo = "u_mob_no";
  static const String columnUserPass = "u_pass";



  static final List<CatModel> allCat = [
    CatModel(id: 1, title: "Snack_party", imgPath: img_snack_party),
    CatModel(id: 2, title: "Travel", imgPath: img_traval),
    CatModel(id: 3, title: "Shopping", imgPath: img_shopping),
    CatModel(id: 4, title: "Coffee", imgPath: img_coffee),
    CatModel(id: 5, title: "Fast-Food", imgPath: img_Fast_Food),
    CatModel(id: 6, title: "Restourant", imgPath: img_restaurant),
    CatModel(id: 7, title: "Movie", imgPath: img_movie),
    CatModel(id: 8, title: "wallet_black_in_white", imgPath: img_wallet_black_in_withe),
    CatModel(id: 9, title: "wallet_color", imgPath: img_wallet),
    CatModel(id: 10, title: "wallet_solide", imgPath: img_wallet_solide),
    CatModel(id: 11, title: "3d_wallet", imgPath: img_3d_wallet),
    CatModel(id: 12, title: "Snack_party", imgPath: img_snack_party),
    CatModel(id: 13, title: "Travel", imgPath: img_traval),
    CatModel(id: 14, title: "Shopping", imgPath: img_shopping),
    CatModel(id: 15, title: "Coffee", imgPath: img_coffee),
    CatModel(id: 16, title: "Fast-Food", imgPath: img_Fast_Food),
    CatModel(id: 17, title: "Restourant", imgPath: img_restaurant),
    CatModel(id: 18, title: "Movie", imgPath: img_movie),
    CatModel(id: 19, title: "wallet_black_in_white", imgPath: img_wallet_black_in_withe),
    CatModel(id: 20, title: "wallet_color", imgPath: img_wallet),
    CatModel(id: 21, title: "wallet_solide", imgPath: img_wallet_solide),
    CatModel(id: 22, title: "3d_wallet", imgPath: img_3d_wallet),
  ];

}