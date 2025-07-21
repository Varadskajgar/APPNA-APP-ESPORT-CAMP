const mongoose = require('mongoose');

const WalletSchema = new mongoose.Schema({
  userId: { type: String, required: true, unique: true },
  balance: { type: Number, default: 0 },
  username: { type: String, required: true },
});

module.exports = mongoose.model('Wallet', WalletSchema); 