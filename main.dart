import 'book.dart';
import 'library_member.dart';
import 'staff.dart';

void main() {
  // Create staff
  final staff = Staff(
    staffId: 'S001',
    name: 'John Doe',
    address: '123 Library St',
    phoneNumber: '555-0100',
    email: 'john@library.com',
  );

  // Create book
  final book = Book(
    isbn: '978-3-16-148410-0',
    title: 'The Great Gatsby',
    author: 'F. Scott Fitzgerald',
    publisher: 'Scribner',
    yearOfPublication: 1925,
    numberOfCopies: 5,
    category: 'Fiction',
  );

  // Create member
  final member = LibraryMember(
    memberId: 'M001',
    name: 'Alice Smith',
    address: '456 Reader Ave',
    phoneNumber: '555-0200',
    email: 'alice@email.com',
    joinDate: DateTime.now(),
    membershipStatus: 'Active',
  );

  // Staff manages book and member
  staff.manageBookData(book);
  staff.manageMemberData(member);

  // Process loan
  final loan = staff.processLoan(book, member);
  print(loan);

  // Simulate book return after some time
  staff.processReturn(book, member, loan);
  
  // Calculate fines
  staff.calculateFines(loan);
  
  if (loan.penalties > 0) {
    member.payFine(loan);
  }
}