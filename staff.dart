import 'book.dart';
import 'library_member.dart';
import 'loan_transaction.dart';

class Staff {
  String staffId;
  String name;
  String address;
  String phoneNumber;
  String email;
  
  List<Book> managedBooks = [];
  List<LibraryMember> managedMembers = [];

  Staff({
    required this.staffId,
    required this.name,
    required this.address,
    required this.phoneNumber,
    required this.email,
  });

  void manageBookData(Book book, {bool add = true}) {
    if (add) {
      managedBooks.add(book);
      print('$name added book: ${book.title}');
    } else {
      managedBooks.remove(book);
      print('$name removed book: ${book.title}');
    }
  }

  void manageMemberData(LibraryMember member, {bool add = true}) {
    if (add) {
      managedMembers.add(member);
      print('$name added member: ${member.name}');
    } else {
      managedMembers.remove(member);
      print('$name removed member: ${member.name}');
    }
  }

  LoanTransaction processLoan(Book book, LibraryMember member) {
    final loan = LoanTransaction(
      loanId: 'LOAN-${DateTime.now().millisecondsSinceEpoch}',
      loanDate: DateTime.now(),
      expectedRepaymentDate: DateTime.now().add(Duration(days: 14)),
      loanStatus: 'Active',
      book: book,
      member: member,
    );
    
    member.borrowBook(book, loan);
    print('$name processed loan: ${loan.loanId}');
    return loan;
  }

  void processReturn(Book book, LibraryMember member, LoanTransaction loan) {
    member.returnBook(book, loan);
    print('$name processed return for: ${book.title}');
  }

  void calculateFines(LoanTransaction loan) {
    loan.calculatePenalty();
    print('$name calculated fine: \$${loan.penalties} for loan ${loan.loanId}');
  }

  @override
  String toString() {
    return 'Staff{staffId: $staffId, name: $name, managedBooks: ${managedBooks.length}, managedMembers: ${managedMembers.length}}';
  }
}