const express = require('express');
const router = express.Router();
const Wallet = require('../models/Wallet');
const Transaction = require('../models/Transaction');
const mongoose = require('mongoose');

// Get wallet by userId
router.get('/:userId', async (req, res) => {
  try {
    const wallet = await Wallet.findOne({ userId: req.params.userId });
    if (!wallet) return res.status(404).json({ message: 'Wallet not found' });
    res.json(wallet);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Get transactions by userId
router.get('/:userId/transactions', async (req, res) => {
  try {
    const transactions = await Transaction.find({ userId: req.params.userId }).sort({ timestamp: -1 });
    res.json(transactions);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Add money to wallet
router.post('/:userId/add', async (req, res) => {
  const { amount } = req.body;
  if (typeof amount !== 'number' || amount <= 0) {
    return res.status(400).json({ message: 'Invalid amount' });
  }
  try {
    let wallet = await Wallet.findOne({ userId: req.params.userId });
    if (!wallet) {
      wallet = new Wallet({ userId: req.params.userId, balance: 0 });
    }
    wallet.balance += amount;
    await wallet.save();
    const transaction = new Transaction({ userId: req.params.userId, amount, type: 'deposit' });
    await transaction.save();
    res.json({ wallet, transaction });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Withdraw money from wallet
router.post('/:userId/withdraw', async (req, res) => {
  const { amount } = req.body;
  if (typeof amount !== 'number' || amount <= 0) {
    return res.status(400).json({ message: 'Invalid amount' });
  }
  try {
    const wallet = await Wallet.findOne({ userId: req.params.userId });
    if (!wallet) return res.status(404).json({ message: 'Wallet not found' });
    if (wallet.balance < amount) {
      return res.status(400).json({ message: 'Insufficient balance' });
    }
    wallet.balance -= amount;
    await wallet.save();
    const transaction = new Transaction({ userId: req.params.userId, amount: -amount, type: 'withdrawal' });
    await transaction.save();
    res.json({ wallet, transaction });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Get wallet count
router.get('/count', async (req, res) => {
  const count = await Wallet.countDocuments();
  res.json({ count });
});

module.exports = router; 