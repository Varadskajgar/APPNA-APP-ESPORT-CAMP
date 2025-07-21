const express = require('express');
const cors = require('cors');
const mongoose = require('mongoose');
require('dotenv').config();

const app = express();

app.use(cors());
app.use(express.json());

// Connect to MongoDB Atlas
mongoose.connect(process.env.MONGODB_URI, {
  useNewUrlParser: true,
  useUnifiedTopology: true,
})
.then(() => console.log('Connected to MongoDB Atlas'))
.catch((err) => {
  console.error('MongoDB connection error:', err);
  process.exit(1);
});

app.use('/users', require('./routes/users'));
app.use('/tournaments', require('./routes/tournaments'));
app.use('/games', require('./routes/games'));
app.use('/joiners', require('./routes/joiners'));
app.use('/admins', require('./routes/admins'));
app.use('/collections', require('./routes/collections'));
app.use('/wallets', require('./routes/wallets'));
app.use('/auth', require('./routes/auth'));
app.use('/leaderboard', require('./routes/leaderboard'));

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Backend server running on port ${PORT}`);
}); 