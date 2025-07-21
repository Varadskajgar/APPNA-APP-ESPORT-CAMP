const mongoose = require('mongoose');

const collectionSchema = new mongoose.Schema({
  name: String,
  type: String,
  description: String,
  createdAt: { type: Date, default: Date.now }
});

module.exports = mongoose.model('Collection', collectionSchema); 