class IssueRecord {
  const IssueRecord({
    required this.deviceOwner,
    required this.userName,
    required this.userEmail,
    required this.userContact,
    required this.title,
    required this.description,
    required this.userDevice,
    required this.mediaUris,
    required this.createdAt,
  });

  final String deviceOwner;
  final String userName;
  final String userEmail;
  final String userContact;
  final String title;
  final String description;
  final String userDevice;
  final List<String> mediaUris;
  final DateTime createdAt;
}