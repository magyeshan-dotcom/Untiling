import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/meal.dart';

class GPTMealService {
  // TODO : 본인의 OpenAI API Key
  static const apiKey = "YOUR_OPENAI_API_KEY";

  static Future<List<Meal>> analyze(File image) async {
    final bytes = await image.readAsBytes();

    final base64Image = base64Encode(bytes);

    final response = await http.post(
      Uri.parse("https://api.openai.com/v1/chat/completions"),
      headers: {
        "Authorization": "Bearer $apiKey",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "model": "gpt-4.1",
        "messages": [
          {
            "role": "system",
            "content":
                "너는 학교 급식표 분석 AI이다. 반드시 JSON만 반환한다."
          },
          {
            "role": "user",
            "content": [
              {
                "type": "text",
                "text":
                    """
이 급식표 이미지를 분석해.

반드시 아래 형식으로만 반환해.

[
 {
   "date":"2025-07-01",
   "menu":[
      "쌀밥",
      "미역국",
      "돈까스"
   ]
 }
]

조건

- 날짜별로 분리
- 메뉴만 추출
- 알레르기 번호 제거
- 칼로리 제거
- JSON만 출력
"""
              },
              {
                "type": "image_url",
                "image_url": {
                  "url": "data:image/png;base64,$base64Image"
                }
              }
            ]
          }
        ]
      }),
    );

    final data = jsonDecode(response.body);

    final content =
        data["choices"][0]["message"]["content"];

    final List list = jsonDecode(content);

    return list.map((e) {
      return Meal(
        date: DateTime.parse(e["date"]),
        menu: List<String>.from(e["menu"]),
      );
    }).toList();
  }
}