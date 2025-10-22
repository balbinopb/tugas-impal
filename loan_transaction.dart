import 'book.dart';
import 'library_member.dart';

class LoanTransaction {
  String loanId;
  DateTime loanDate;
  DateTime expectedRepaymentDate;
  DateTime? returnDate;
  String loanStatus;
  double penalties;
  
  Book book;
  LibraryMember member;

  LoanTransaction({
    required this.loanId,
    required this.loanDate,
    required this.expectedRepaymentDate,
    this.returnDate,
    required this.loanStatus,
    this.penalties = 0.0,
    required this.book,
    required this.member,
  });

  void calculatePenalty() {
    if (returnDate == null) {
      // Calculate penalty for not yet returned books
      final today = DateTime.now();
      if (today.isAfter(expectedRepaymentDate)) {
        final overdueDays = today.difference(expectedRepaymentDate).inDays;
        penalties = overdueDays * 1.0; // $1 per day
      }
    } else {
      // Calculate penalty for returned books
      if (returnDate!.isAfter(expectedRepaymentDate)) {
        final overdueDays = returnDate!.difference(expectedRepaymentDate).inDays;
        penalties = overdueDays * 1.0; // $1 per day
      }
    }
  }

  void updateLoanStatus() {
    if (returnDate != null) {
      loanStatus = 'Returned';
      calculatePenalty();
    } else if (DateTime.now().isAfter(expectedRepaymentDate)) {
      loanStatus = 'Overdue';
      calculatePenalty();
    } else {
      loanStatus = 'Active';
    }
  }

  @override
  String toString() {
    return 'LoanTransaction{loanId: $loanId, book: ${book.title}, status: $loanStatus, penalties: \$$penalties}';
  }
}