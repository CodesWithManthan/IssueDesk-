import 'package:equatable/equatable.dart';

import '../local/tables/media_items_table.dart';

class MediaAttachment extends Equatable {
  const MediaAttachment({
    required this.uri,
    required this.displayName,
    required this.type,
  });

  final String uri;
  final String displayName;
  final MediaType type;

  @override
  List<Object?> get props => [uri, displayName, type];
}

class IssueDraft extends Equatable {
  const IssueDraft({
    this.userName = '',
    this.userEmail = '',
    this.userContact = '',
    this.title = '',
    this.description = '',
    this.userDevice = '',
    this.media = const [],
  });

  final String userName;
  final String userEmail;
  final String userContact;
  final String title;
  final String description;
  final String userDevice;
  final List<MediaAttachment> media;

  IssueDraft copyWith({
    String? userName,
    String? userEmail,
    String? userContact,
    String? title,
    String? description,
    String? userDevice,
    List<MediaAttachment>? media,
  }) {
    return IssueDraft(
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      userContact: userContact ?? this.userContact,
      title: title ?? this.title,
      description: description ?? this.description,
      userDevice: userDevice ?? this.userDevice,
      media: media ?? this.media,
    );
  }

  @override
  List<Object?> get props =>
      [userName, userEmail, userContact, title, description, userDevice, media];
}