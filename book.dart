class Book {
  String isbn;
  String title;
  String author;
  String publisher;
  int yearOfPublication;
  int numberOfCopies;
  String category;

  Book({
    required this.isbn,
    required this.title,
    required this.author,
    required this.publisher,
    required this.yearOfPublication,
    required this.numberOfCopies,
    required this.category,
  });

  void updateBookInfo({
    String? title,
    String? author,
    String? publisher,
    int? yearOfPublication,
    int? numberOfCopies,
    String? category,
  }) {
    if (title != null) this.title = title;
    if (author != null) this.author = author;
    if (publisher != null) this.publisher = publisher;
    if (yearOfPublication != null) this.yearOfPublication = yearOfPublication;
    if (numberOfCopies != null) this.numberOfCopies = numberOfCopies;
    if (category != null) this.category = category;
  }

  bool checkAvailability() {
    return numberOfCopies > 0;
  }

  @override
  String toString() {
    return 'Book{isbn: $isbn, title: $title, author: $author, available: ${checkAvailability()}}';
  }
}