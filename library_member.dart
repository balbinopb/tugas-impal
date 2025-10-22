
import 'book.dart';
import 'loan_transaction.dart';

class LibraryMember {
  String memberId;
  String name;
  String address;
  String phoneNumber;
  String email;
  DateTime joinDate;
  String membershipStatus;
  List<LoanTransaction> loans = [];

  LibraryMember({
    required this.memberId,
    required this.name,
    required this.address,
    required this.phoneNumber,
    required this.email,
    required this.joinDate,
    required this.membershipStatus,
  });

  void borrowBook(Book book, LoanTransaction loan) {
    if (book.checkAvailability() && membershipStatus == 'Active') {
      book.numberOfCopies--;
      loans.add(loan);
      print('$name borrowed ${book.title}');
    } else {
      print('Cannot borrow book. Check availability or membership status.');
    }
  }

  void returnBook(Book book, LoanTransaction loan) {
    book.numberOfCopies++;
    loan.returnDate = DateTime.now();
    loan.updateLoanStatus();
    print('$name returned ${book.title}');
  }

  void payFine(LoanTransaction loan) {
    if (loan.penalties > 0) {
      print('$name paid fine: \$${loan.penalties}');
      loan.penalties = 0.0;
    } else {
      print('No fines to pay.');
    }
  }

  @override
  String toString() {
    return 'LibraryMember{memberId: $memberId, name: $name, status: $membershipStatus}';
  }
}