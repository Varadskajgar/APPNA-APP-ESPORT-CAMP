const mongoose = require('mongoose');

const TransactionSchema = new mongoose.Schema({
  walletId: { type: mongoose.Schema.Types.ObjectId, ref: 'Wallet', required: true },
  description: { type: String, required: true },
  amount: { type: Number, required: true },
  type: { type: String, enum: ['credit', 'debit'], required: true },
  time: { type: String, required: true },
  status: { type: String, required: true },
});

module.exports = mongoose.model('Transaction', TransactionSchema); 