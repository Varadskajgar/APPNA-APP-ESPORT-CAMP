const mongoose = require('mongoose');

const adminSchema = new mongoose.Schema({
  email: { type: String, required: true, unique: true },
  name: String,
  role: { type: String, default: 'Admin' },
  status: { type: String, default: 'Active' }
});

module.exports = mongoose.model('Admin', adminSchema); 