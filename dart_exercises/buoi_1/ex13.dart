void main() {
  Map<String, dynamic> book = {
    "title": "The Great Gatsby",
    "author": "F. Scott Fitzgerald",
    "page": 223
  };
  book.forEach((key, value) => print("key is $key and value is $value"));
}