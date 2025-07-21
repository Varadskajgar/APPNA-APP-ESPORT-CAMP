const express = require('express');
const router = express.Router();
const Game = require('../models/Game');

// Get all games
router.get('/', async (req, res) => {
  const games = await Game.find();
  res.json(games);
});

// Get a single game by ID
router.get('/:id', async (req, res) => {
  const game = await Game.findById(req.params.id);
  if (!game) return res.status(404).json({ error: 'Game not found' });
  res.json(game);
});

// Create a game
router.post('/', async (req, res) => {
  const game = await Game.create(req.body);
  res.json(game);
});

// Update a game
router.put('/:id', async (req, res) => {
  const game = await Game.findByIdAndUpdate(req.params.id, req.body, { new: true });
  res.json(game);
});

// Delete a game
router.delete('/:id', async (req, res) => {
  await Game.findByIdAndDelete(req.params.id);
  res.json({ success: true });
});

module.exports = router; 