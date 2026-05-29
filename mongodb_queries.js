// ==========================================
// 1. ВСТАВКА ДОКУМЕНТОВ (Денормализованная структура: автор вложен в книгу)
// ==========================================
db.books.insertMany([
  {
    title: "1984",
    genre: "Dystopia",
    price: 12.99,
    author: { name: "George Orwell", country: "United Kingdom" }
  },
  {
    title: "Animal Farm",
    genre: "Satire",
    price: 9.99,
    author: { name: "George Orwell", country: "United Kingdom" }
  },
  {
    title: "The Hobbit",
    genre: "Fantasy",
    price: 15.50,
    author: { name: "J.R.R. Tolkien", country: "United Kingdom" }
  },
  {
    title: "Fahrenheit 451",
    genre: "Sci-Fi",
    price: 11.20,
    author: { name: "Ray Bradbury", country: "USA" }
  }
]);

// ==========================================
// 2. ВЫБОРКА И ПОИСК ПО АТРИБУТАМ
// ==========================================
db.books.find({ genre: "Dystopia" }, { title: 1, price: 1 });

// ==========================================
// 3. АГРЕГАЦИЯ (Aggregation Framework: Подсчет книг по автору)
// ==========================================
db.books.aggregate([
  {
    $group: {
      _id: "$author.name",
      total_books: { $sum: 1 }
    }
  }
]);
