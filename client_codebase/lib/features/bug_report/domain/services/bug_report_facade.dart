import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/usecases/bug_report/submit_bug_report_usecase.dart';

@injectable
class BugReportFacade {
  BugReportFacade(this.submitBugReportUseCase);
  final SubmitBugReportUseCase submitBugReportUseCase;
}
