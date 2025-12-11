import React, { useState, useEffect } from 'react';
import axios from 'axios';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:4000/api';

function App() {
  const [shelves, setShelves] = useState([]);
  const [books, setBooks] = useState([]);
  const [newShelf, setNewShelf] = useState({ number: '', address: '' });
  const [newBook, setNewBook] = useState({ title: '', author: '', shelf_id: '' });

  useEffect(() => {
    fetchShelves();
    fetchBooks();
  }, []);

  const fetchShelves = async () => {
    try {
      const response = await axios.get(`${API_URL}/shelves`);
      setShelves(response.data.data);
    } catch (error) {
      console.error('Error fetching shelves:', error);
    }
  };

  const fetchBooks = async () => {
    try {
      const response = await axios.get(`${API_URL}/books`);
      setBooks(response.data.data);
    } catch (error) {
      console.error('Error fetching books:', error);
    }
  };

  const handleShelfSubmit = async (e) => {
    e.preventDefault();
    try {
      await axios.post(`${API_URL}/shelves`, { shelf: newShelf });
      setNewShelf({ number: '', address: '' });
      fetchShelves();
    } catch (error) {
      console.error('Error creating shelf:', error);
    }
  };

  const handleBookSubmit = async (e) => {
    e.preventDefault();
    try {
      await axios.post(`${API_URL}/books`, { book: newBook });
      setNewBook({ title: '', author: '', shelf_id: '' });
      fetchBooks();
    } catch (error) {
      console.error('Error creating book:', error);
    }
  };

  return (
    <div style={{ padding: '20px' }}>
      <h1>Library Management</h1>

      <div style={{ display: 'flex', gap: '50px' }}>
        <div>
          <h2>Add Shelf</h2>
          <form onSubmit={handleShelfSubmit}>
            <div>
              <input
                type="text"
                placeholder="Number"
                value={newShelf.number}
                onChange={(e) => setNewShelf({ ...newShelf, number: e.target.value })}
                required
              />
            </div>
            <div>
              <input
                type="text"
                placeholder="Address"
                value={newShelf.address}
                onChange={(e) => setNewShelf({ ...newShelf, address: e.target.value })}
                required
              />
            </div>
            <button type="submit">Create Shelf</button>
          </form>
        </div>

        <div>
          <h2>Add Book</h2>
          <form onSubmit={handleBookSubmit}>
            <div>
              <input
                type="text"
                placeholder="Title"
                value={newBook.title}
                onChange={(e) => setNewBook({ ...newBook, title: e.target.value })}
                required
              />
            </div>
            <div>
              <input
                type="text"
                placeholder="Author"
                value={newBook.author}
                onChange={(e) => setNewBook({ ...newBook, author: e.target.value })}
                required
              />
            </div>
            <div>
              <select
                value={newBook.shelf_id}
                onChange={(e) => setNewBook({ ...newBook, shelf_id: e.target.value })}
                required
              >
                <option value="">Select Shelf</option>
                {shelves.map((shelf) => (
                  <option key={shelf.id} value={shelf.id}>
                    {shelf.number} - {shelf.address}
                  </option>
                ))}
              </select>
            </div>
            <button type="submit">Add Book</button>
          </form>
        </div>
      </div>

      <hr />

      <h2>Books List</h2>
      <ul>
        {books.map((book) => (
          <li key={book.id}>
            <strong>{book.title}</strong> by {book.author} (Shelf ID: {book.shelf_id})
          </li>
        ))}
      </ul>
    </div>
  );
}

export default App;
