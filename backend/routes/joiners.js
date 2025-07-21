const express = require('express');
const router = express.Router();
const Joiner = require('../models/Joiner');

// Get all joiners
router.get('/', async (req, res) => {
  const joiners = await Joiner.find().populate('userId').populate('tournamentId');
  res.json(joiners);
});

// Get a single joiner by ID
router.get('/:id', async (req, res) => {
  const joiner = await Joiner.findById(req.params.id).populate('userId').populate('tournamentId');
  if (!joiner) return res.status(404).json({ error: 'Joiner not found' });
  res.json(joiner);
});

// Create a joiner
router.post('/', async (req, res) => {
  const joiner = await Joiner.create(req.body);
  res.json(joiner);
});

// Update a joiner
router.put('/:id', async (req, res) => {
  const joiner = await Joiner.findByIdAndUpdate(req.params.id, req.body, { new: true });
  res.json(joiner);
});

// Delete a joiner
router.delete('/:id', async (req, res) => {
  await Joiner.findByIdAndDelete(req.params.id);
  res.json({ success: true });
});

module.exports = router; 