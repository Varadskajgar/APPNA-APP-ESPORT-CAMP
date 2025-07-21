const express = require('express');
const router = express.Router();
const User = require('../models/User');
const Guild = require('../models/Guild');

// Global leaderboard: top users by rating
router.get('/global', async (req, res) => {
  try {
    const users = await User.find().sort({ rating: -1 }).limit(50).select('username avatar rating guildId');
    res.json(users);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Guild leaderboard: top guilds by totalRating
router.get('/guilds', async (req, res) => {
  try {
    const guilds = await Guild.find().sort({ totalRating: -1 }).limit(50).populate('leaderId', 'username').select('name totalRating members bannerImage');
    res.json(guilds);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Get leaderboard entry count
router.get('/count', async (req, res) => {
  const count = await User.countDocuments({ rating: { $gt: 0 } });
  res.json({ count });
});

module.exports = router; 