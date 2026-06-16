const express = require('express');
const mongoose = require('mongoose');

const app = express();
const books = []; // Included from starting template

// Parse JSON bodies
app.use(express.json());

// Connect to MongoDB
mongoose.connect('mongodb://127.0.0.1:27017/bookstore')
  .then(() => console.log('Connected to MongoDB...'))
  .catch(err => console.error('Could not connect to MongoDB...', err));

// Define the Book schema and model
const bookSchema = new mongoose.Schema({
  title: { type: String, required: true },
  author: { type: String, required: true },
  price: { type: Number, required: true }
});

const Book = mongoose.model('Book', bookSchema);

// POST /api/books - Add a new book and return the saved book
app.post('/api/books', async (req, res) => {
  try {
    const { title, author, price } = req.body;
    const newBook = new Book({ title, author, price });
    const savedBook = await newBook.save();
    res.status(201).json(savedBook);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

// GET /api/books - Return all books
app.get('/api/books', async (req, res) => {
  try {
    const allBooks = await Book.find({});
    res.json(allBooks);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// GET /api/books/:id - Return one book by ID, 404 if not found
app.get('/api/books/:id', async (req, res) => {
  try {
    const book = await Book.findById(req.params.id);
    if (!book) {
      return res.status(404).json({ error: 'Book not found' });
    }
    res.json(book);
  } catch (error) {
    if (error.name === 'CastError') {
      return res.status(404).json({ error: 'Book not found' });
    }
    res.status(500).json({ error: error.message });
  }
});

// PUT /api/books/:id - Update a book by ID, 404 if not found
app.put('/api/books/:id', async (req, res) => {
  try {
    const { title, author, price } = req.body;
    const updatedBook = await Book.findByIdAndUpdate(
      req.params.id,
      { title, author, price },
      { returnDocument: 'after', runValidators: true }
    );
    if (!updatedBook) {
      return res.status(404).json({ error: 'Book not found' });
    }
    res.json(updatedBook);
  } catch (error) {
    if (error.name === 'CastError') {
      return res.status(404).json({ error: 'Book not found' });
    }
    res.status(400).json({ error: error.message });
  }
});

// DELETE /api/books/:id - Delete a book by ID, 404 if not found
app.delete('/api/books/:id', async (req, res) => {
  try {
    const deletedBook = await Book.findByIdAndDelete(req.params.id);
    if (!deletedBook) {
      return res.status(404).json({ error: 'Book not found' });
    }
    res.json(deletedBook);
  } catch (error) {
    if (error.name === 'CastError') {
      return res.status(404).json({ error: 'Book not found' });
    }
    res.status(500).json({ error: error.message });
  }
});

app.listen(3000, () => {
  console.log('Bookstore API is running on port 3000');
});
