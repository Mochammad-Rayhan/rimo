/// Model representing a search history item in the AI Skill Match feature.
class SearchHistoryModel {
  final String companyName;
  final String jobTitle;
  final String? logoUrl;
  final DateTime searchDate;

  const SearchHistoryModel({
    required this.companyName,
    required this.jobTitle,
    this.logoUrl,
    required this.searchDate,
  });

  /// Dummy data for development
  static List<SearchHistoryModel> get dummyHistory => [
    SearchHistoryModel(
      companyName: 'PT Cakra Solusi Mandiri',
      jobTitle: 'Data Analysis',
      searchDate: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    SearchHistoryModel(
      companyName: 'PT Pilar Kreatif Nusantara',
      jobTitle: 'UI/UX Designer',
      searchDate: DateTime.now().subtract(const Duration(days: 1)),
    ),
    SearchHistoryModel(
      companyName: 'PT Digital Solusi Indonesia',
      jobTitle: 'Mobile Developer',
      searchDate: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];
}
