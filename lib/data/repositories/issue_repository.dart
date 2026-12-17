import '../../core/error/failure.dart';
import '../../core/error/result.dart';
import '../local/app_database.dart';
import '../local/daos/issue_dao.dart';
import '../models/issue_draft.dart';
import '../models/issue_record.dart';

class IssueRepository {
  IssueRepository(this._dao);

  final IssueDao _dao;

  /// Saves a completed draft. [deviceOwner] = signed-in Google email.
  Future<Result<int>> submitIssue({
    required String deviceOwner,
    required IssueDraft draft,
  }) {
    return guard(
          () => _dao.insertIssueWithMedia(
        IssuesCompanion.insert(
          deviceOwner: deviceOwner,
          userName: draft.userName.trim(),
          userEmail: draft.userEmail.trim(),
          userContact: draft.userContact.trim(),
          title: draft.title.trim(),
          description: draft.description.trim(),
          userDevice: draft.userDevice,
        ),
        [
          for (final m in draft.media)
            (uri: m.uri, displayName: m.displayName, type: m.type),
        ],
      ),
      onError: (_) => const DatabaseFailure('Could not save your report.'),
    );
  }

  Future<Result<List<IssueRecord>>> getAllForExport() {
    return guard(() async {
      final rows = await _dao.getAllWithMedia();
      return [
        for (final r in rows)
          IssueRecord(
            deviceOwner: r.issue.deviceOwner,
            userName: r.issue.userName,
            userEmail: r.issue.userEmail,
            userContact: r.issue.userContact,
            title: r.issue.title,
            description: r.issue.description,
            userDevice: r.issue.userDevice,
            mediaUris: [for (final m in r.media) m.uri],
            createdAt: r.issue.createdAt,
          ),
      ];
    }, onError: (_) => const DatabaseFailure('Could not load reports.'));
  }

  Future<Result<int>> count() => guard(
    _dao.count,
    onError: (_) => const DatabaseFailure(),
  );
}