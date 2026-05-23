using AutoMapper;
using Scope.Application.Repositories.BugReports;
using Scope.Domain.Entities.BugReports;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.BugReports;

namespace Scope.Infrastructure.Repositories.BugReports;

public class BugReportRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<BugReport, BugReportEntity>(context, mapper),
        IBugReportRepository { }
