class BugReportSubmitDto {
  const BugReportSubmitDto({
    required this.contactEmail,
    required this.description,
  });

  final String contactEmail;
  final String description;
}
