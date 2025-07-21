const express = require('express');
const router = express.Router();
const Wallet = require('../models/Wallet');
const Transaction = require('../models/Transaction');

// For demo: use a single user
const DEMO_USER_ID = 'demo';
const DEMO_USERNAME = 'KrakenGaming';

// GET /wallet (get balance and transactions)
router.get('/', async (req, res) => {
  try {
    let wallet = await Wallet.findOne({ userId: DEMO_USER_ID });
    if (!wallet) {
      wallet = new Wallet({ userId: DEMO_USER_ID, username: DEMO_USERNAME, balance: 2450 });
      await wallet.save();
    }
    const transactions = await Transaction.find({ walletId: wallet._id }).sort({ _id: -1 });
    res.json({ balance: wallet.balance, username: wallet.username, transactions });
  } catch (error) {
    res.status(500).json({ error: 'Failed to fetch wallet' });
  }
});

// POST /wallet/add (add money)
router.post('/add', async (req, res) => {
  const { amount, description } = req.body;
  try {
    let wallet = await Wallet.findOne({ userId: DEMO_USER_ID });
    if (!wallet) {
      wallet = new Wallet({ userId: DEMO_USER_ID, username: DEMO_USERNAME, balance: 0 });
    }
    wallet.balance += amount;
    await wallet.save();
    const tx = new Transaction({
      walletId: wallet._id,
      description: description || 'Added money',
      amount,
      type: 'credit',
      time: new Date().toLocaleString(),
      status: 'Successful',
    });
    await tx.save();
    res.status(201).json(tx);
  } catch (error) {
    res.status(500).json({ error: 'Failed to add money' });
  }
});

// POST /wallet/withdraw (withdraw money)
router.post('/withdraw', async (req, res) => {
  const { amount, description } = req.body;
  try {
    let wallet = await Wallet.findOne({ userId: DEMO_USER_ID });
    if (!wallet) {
      return res.status(400).json({ error: 'Wallet not found' });
    }
    if (wallet.balance < amount) {
      return res.status(400).json({ error: 'Insufficient balance' });
    }
    wallet.balance -= amount;
    await wallet.save();
    const tx = new Transaction({
      walletId: wallet._id,
      description: description || 'Withdraw',
      amount: -amount,
      type: 'debit',
      time: new Date().toLocaleString(),
      status: 'Successful',
    });
    await tx.save();
    res.status(201).json(tx);
  } catch (error) {
    res.status(500).json({ error: 'Failed to withdraw money' });
  }
});

module.exports = router; 