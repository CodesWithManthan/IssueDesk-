import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/issues_table.dart';
import '../tables/media_items_table.dart';

part 'issue_dao.g.dart';

class IssueWithMedia {
  const IssueWithMedia(this.issue, this.media);
  final Issue issue;
  final List<MediaItem> media;
}

@DriftAccessor(tables: [Issues, MediaItems])
class IssueDao extends DatabaseAccessor<AppDatabase> with _$IssueDaoMixin {
  IssueDao(super.db);

  /// Inserts the issue and its media atomically. Returns the new issue id.
  Future<int> insertIssueWithMedia(
      IssuesCompanion issue,
      List<({String uri, String displayName, MediaType type})> media,
      ) {
    return transaction(() async {
      final issueId = await into(issues).insert(issue);
      for (final m in media) {
        await into(mediaItems).insert(
          MediaItemsCompanion.insert(
            issueId: issueId,
            uri: m.uri,
            displayName: m.displayName,
            mediaType: m.type,
          ),
        );
      }
      return issueId;
    });
  }

  /// All issues (oldest first) with their media, for CSV export.
  Future<List<IssueWithMedia>> getAllWithMedia() async {
    final issueRows = await (select(issues)
      ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
    if (issueRows.isEmpty) return const [];

    final mediaRows = await (select(mediaItems)
      ..where((t) => t.issueId.isIn(issueRows.map((i) => i.id))))
        .get();

    final byIssue = <int, List<MediaItem>>{};
    for (final m in mediaRows) {
      byIssue.putIfAbsent(m.issueId, () => []).add(m);
    }
    return [
      for (final i in issueRows) IssueWithMedia(i, byIssue[i.id] ?? const []),
    ];
  }

  Future<int> count() async {
    final countExp = issues.id.count();
    final row = await (selectOnly(issues)..addColumns([countExp])).getSingle();
    return row.read(countExp) ?? 0;
  }
}