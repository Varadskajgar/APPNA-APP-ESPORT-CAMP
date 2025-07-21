const mongoose = require('mongoose');

const TournamentSchema = new mongoose.Schema({
  title: { type: String, required: true },
  gameType: { type: String, required: true },
  mode: { type: String, required: true },
  prize: { type: String, required: true },
  currentParticipants: { type: Number, default: 0 },
  maxParticipants: { type: Number, default: 100 },
  backgroundImage: { type: String, default: '' },
  timeLeft: { type: String, default: '' },
  status: { type: String, enum: ['live', 'upcoming', 'completed'], default: 'upcoming' },
  createdAt: { type: Date, default: Date.now },
});

module.exports = mongoose.model('Tournament', TournamentSchema); 