import 'dart:convert';

import 'package:http/http.dart' as http;

class GeminiService {
  static const String _apiKey ="AIzaSyCIwmZgZdtgTHKq8izwJFHdr7vWdqzS6YY";

  static Future<String> getResponse(String userMessage) async{
   final url=Uri.parse("https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=$_apiKey");

   final response=await http.post(
    url,
    headers: {"Content-type":"application/json"},
    body: jsonEncode({
      "contents":[
        {
          "parts":[
            {"text":userMessage}
          ]
        }
      ]
    })
   );
   final data=jsonDecode(response.body);
   return data['candidates'][0]['content']['parts'][0]['text'];
  }
}