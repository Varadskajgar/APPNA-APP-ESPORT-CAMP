const mongoose = require('mongoose');

const gameSchema = new mongoose.Schema({
  name: { type: String, required: true },
  logo: String,
  description: String
});

module.exports = mongoose.model('Game', gameSchema); 