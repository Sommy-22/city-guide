class AppUser {
  final String uid;
  final String email;
  final String displayName;
  final String photoUrl;

  AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.photoUrl,
  });

  factory AppUser.fromMap(String uid, Map<String, dynamic> m) {
    return AppUser(
      uid: uid,
      email: m['email'] ?? '',
      displayName: m['displayName'] ?? '',
      photoUrl: m['photoUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
          'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
    };
  }
}