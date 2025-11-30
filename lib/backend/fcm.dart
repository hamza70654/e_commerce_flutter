import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> storeTokenInFirestore(String token) async {
  // Get the current user ID
  User? user = FirebaseAuth.instance.currentUser;
  if (user != null) {
    String userId = user.uid;

    // Reference to the "fcm" collection under the user document
    DocumentReference userDoc =
        FirebaseFirestore.instance.collection('users').doc(userId);

    // Store the token in Firestore
    await userDoc.set({
      'token': token,
      'tokenCreatedAt': FieldValue
          .serverTimestamp(), // Optional: to store the timestamp of when the token was created
    }, SetOptions(merge: true)); // Use merge to avoid overwriting other fields
  } else {
    print("No user signed in");
  }
}
