import 'package:url_launcher/url_launcher.dart';

class MealLinkService {
  static final Uri _url = Uri.parse(
    "https://hwajung-h.goegy.kr/hwajung-h/na/ntt/selectNttList.do?mi=6586&bbsId=3167",
  );

  static Future<void> openMealPage() async {
    if (!await launchUrl(
      _url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception("페이지를 열 수 없습니다.");
    }
  }
}