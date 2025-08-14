import 'package:oddoc/models/supponsered.dart';
import 'package:oddoc/network/apiservices.dart';
import 'package:oddoc/utils/util.dart';

class Repository {
  final ApiService networkService;

  Repository({required this.networkService});

  Future<List<dynamic>> checkSponsor(sponsor) async {
    var token = await checkLoggedInToken();

    /// get dynamic server
    final sponserData = await networkService.checkSponsorValidity(token, sponsor);
    if (sponserData[0] == true && sponserData[1] != null) {
      List<SuponseredModel> sponsorDataTemp =
      List<SuponseredModel>.from(sponserData[1].map((e) => SuponseredModel.fromJson(e)));
      return [true, sponsorDataTemp];
    }

    return [false, []];
  }

}
