import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  //for stooring data in cloud firestore
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  //for authentication
  final FirebaseAuth _auth = FirebaseAuth.instance;

// //-----for SignUp Authentication
//   Future<String> signUpUser({
//     required String name,
//     required String email,
//     required String phone,
//     required String password,
//   }) async {
//     String res = "Some error occurred";
//     try {
//       if (email.isEmpty || password.isEmpty || name.isEmpty || phone.isEmpty) {
//         //register user in firebase authentication WITH EMAIL AND PASSWORD
//         UserCredential credential = await _auth.createUserWithEmailAndPassword(
//             email: email, password: password);

//         //add admin user to  our cloud firestore
//         await _firestore.collection("users").doc(credential.user!.uid).set({
//           'name': name,
//           'email': email,
//           'phone': phone,
//           'uid': credential.user!.uid,
//         });

//         res = "success";
//       }
//     } catch (e) {
//       return e.toString();
//     }

//     return res;
//   }
Future<String> signUpUser({
  required String name,
  required String email,
  required String phone,
  required String password,
}) async {
  String res = "Some error occurred";
  try {
    if (email.isNotEmpty && password.isNotEmpty && name.isNotEmpty && phone.isNotEmpty) {
      // register user in Firebase Authentication
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);

      // add user to Cloud Firestore
      await _firestore.collection("users").doc(credential.user!.uid).set({
        'name': name,
        'email': email,
        'phone': phone,
        'uid': credential.user!.uid,
      });

      res = "success";
    } else {
      res = "Please fill all the fields";
    }
  } catch (e) {
    return e.toString();
  }

  return res;
}

  //------for Login Authentication
  Future<String> loginUser({
    required String email,
    required String password,
  }) async {
    String res = "Some error occurred";
    try {
      if (email.isNotEmpty || password.isNotEmpty) {
        //login user in firebase authentication WITH EMAIL AND PASSWORD
        await _auth.signInWithEmailAndPassword(
            email: email, password: password);
        res = "success";
      } else {
        res = "Please enter all the fields";
      }
    } catch (e) {
      return e.toString();
    }
    return res;
  }
}
