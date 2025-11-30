import 'dart:convert';

import 'package:Elbarakamarket/backend/schema/category/category_record.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;

Future<(DocumentReference<Object?>, String?)> getNameRefCategory(
    DocumentReference? subcategoryRef) async {
  final query =
      await CategoryRecord.getDocumentOnce(subcategoryRef!.parent.parent!);

  return (query.reference, query.categoryName);
}

void sendNotification(String token, String title, String body) async {
  final response = await http.post(
    Uri.parse('http://10.0.2.2:3000/sendNotification'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, String>{
      'token': token,
      'title': title,
      'body': body,
    }),
  );

  if (response.statusCode == 200) {
    print('Notification sent successfully');
  } else {
    print('Failed to send notification');
  }
}
