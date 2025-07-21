const express = require('express');
const router = express.Router();
const Tournament = require('../models/Tournament'); // Assuming Tournament model is in ../models/Tournament.js

// GET /tournaments?status=live|upcoming|completed
router.get('/', async (req, res) => {
  const { status } = req.query;
  let query = {};
  if (status && status !== 'all') {
    query.status = status.toLowerCase();
  }
  try {
    const tournaments = await Tournament.find(query).sort({ createdAt: -1 });
    res.json(tournaments);
  } catch (error) {
    res.status(500).json({ error: 'Failed to fetch tournaments' });
  }
});

// POST /tournaments (create new tournament)
router.post('/', async (req, res) => {
  const t = req.body;
  try {
    const newTournament = new Tournament(t);
    await newTournament.save();
    res.status(201).json(newTournament);
  } catch (error) {
    res.status(500).json({ error: 'Failed to create tournament' });
  }
});

// GET /tournaments/:id
router.get('/:id', async (req, res) => {
  try {
    const tournament = await Tournament.findById(req.params.id);
    if (!tournament) return res.status(404).json({ error: 'Not found' });
    res.json(tournament);
  } catch (error) {
    res.status(500).json({ error: 'Failed to fetch tournament' });
  }
});

// PUT /tournaments/:id (update)
router.put('/:id', async (req, res) => {
  try {
    const tournament = await Tournament.findByIdAndUpdate(req.params.id, req.body, { new: true });
    if (!tournament) return res.status(404).json({ error: 'Not found' });
    res.json(tournament);
  } catch (error) {
    res.status(500).json({ error: 'Failed to update tournament' });
  }
});

// DELETE /tournaments/:id
router.delete('/:id', async (req, res) => {
  try {
    const tournament = await Tournament.findByIdAndDelete(req.params.id);
    if (!tournament) return res.status(404).json({ error: 'Not found' });
    res.status(204).end();
  } catch (error) {
    res.status(500).json({ error: 'Failed to delete tournament' });
  }
});

// Get tournament count
router.get('/count', async (req, res) => {
  const count = await Tournament.countDocuments();
  res.json({ count });
});

module.exports = router; 