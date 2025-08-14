// class LoginModel {
//   String? token;
//   String? message;
//   String? error;

//   LoginModel({this.token, this.message, this.error});

//   LoginModel.fromJson(Map<String, dynamic> json) {
//     token = json['token'];
//     message = json['message'];
//     error = json['error'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['token'] = token;
//     data['message'] = message;
//     data['error'] = error;
//     return data;
//   }
// }
class LoginModel {
  String? token;
  String? message;
  String? error;
  Null document;
  UserCardSelection? userCardSelection;
  int? isDocumentSent;
  int? isBasicProfileCompleted;
  int? isCardPurchased;
  int? isProfilePictureSaved;
  String? profilePicture;

  LoginModel(
      {this.token,
      this.message,
      this.error,
      this.document,
      this.userCardSelection,
      this.isDocumentSent,
      this.isBasicProfileCompleted,
      this.isCardPurchased,
      this.isProfilePictureSaved,
      this.profilePicture});

  LoginModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    message = json['message'];
    error = json['error'];
    document = json['document'];
    userCardSelection = json['user_card_selection'] != null
        ? UserCardSelection.fromJson(json['user_card_selection'])
        : null;
    isDocumentSent = json['is_document_sent'];
    isBasicProfileCompleted = json['is_basic_profile_completed'];
    isCardPurchased = json['is_card_purchased'];
    isProfilePictureSaved = json['is_profile_picture_saved'];
    profilePicture = json['profile_picture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    data['message'] = message;
    data['error'] = error;
    data['document'] = document;
    if (userCardSelection != null) {
      data['user_card_selection'] = userCardSelection!.toJson();
    }
    data['is_document_sent'] = isDocumentSent;
    data['is_basic_profile_completed'] = isBasicProfileCompleted;
    data['is_card_purchased'] = isCardPurchased;
    data['is_profile_picture_saved'] = isProfilePictureSaved;
    data['profile_picture'] = profilePicture;
    return data;
  }
}

class UserCardSelection {
  String? userId;
  String? cardId;
  String? platform;

  UserCardSelection({this.userId, this.cardId, this.platform});

  UserCardSelection.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    cardId = json['card_id'];
    platform = json['platform'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['card_id'] = cardId;
    data['platform'] = platform;
    return data;
  }
}
