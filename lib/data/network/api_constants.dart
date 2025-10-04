class APIConstant {
  static const Duration APITimeOut = Duration(seconds: 60);

  /// post APIs
  static const login = baseUrl + "login";//
  static const logOut = baseUrl + "logout";//
  static const signIn = baseUrl + "register";//
  static const search = baseUrl + "search?q=";//XXX
  static const tourReservation = baseUrl + "tour/reservation";//
  static const visaReservation = baseUrl + "visa/reservation";//

  /// get APIS
  static const base = 'https://alfursantravel.com/';
  static const baseUrl = '${base}api/v2/';
  static const allVisas = baseUrl + "visas";//
  static const visaDetails = baseUrl + "visa/";//
  static const allTours = baseUrl + "tours";//
  static const toursDetails = baseUrl + "tour/";//
  static const gallery = baseUrl + "gallery";//
  static const videos = baseUrl + "videos";//XXX
  static const about = baseUrl + "about";//XXX

  /// TODO: need to set the right endPoint for profile
  static const profile = baseUrl + "profile";//XXX

  /// TODO: need to set the right endPoint for notification
  static const notification = baseUrl + "notifications";//
  static const image = base + "public/image/";//XXX



  static const contactUs = baseUrl + "send-message";//XXX
  static const deleteAccount = baseUrl + "account/delete";//XXX
}
