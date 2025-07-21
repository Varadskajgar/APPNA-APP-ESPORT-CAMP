const mongoose = require('mongoose');

const guildSchema = new mongoose.Schema({
  name: { type: String, required: true },
  description: String,
  leaderId: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
  members: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
  totalRating: { type: Number, default: 0 },
  createdAt: { type: Date, default: Date.now },
  bannerImage: String
});

module.exports = mongoose.model('Guild', guildSchema); 