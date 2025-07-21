const express = require('express');
const router = express.Router();
const Collection = require('../models/Collection');

// Get all collections
router.get('/', async (req, res) => {
  const collections = await Collection.find();
  res.json(collections);
});

// Get a single collection by ID
router.get('/:id', async (req, res) => {
  const collection = await Collection.findById(req.params.id);
  if (!collection) return res.status(404).json({ error: 'Collection not found' });
  res.json(collection);
});

// Create a collection
router.post('/', async (req, res) => {
  const collection = await Collection.create(req.body);
  res.json(collection);
});

// Update a collection
router.put('/:id', async (req, res) => {
  const collection = await Collection.findByIdAndUpdate(req.params.id, req.body, { new: true });
  res.json(collection);
});

// Delete a collection
router.delete('/:id', async (req, res) => {
  await Collection.findByIdAndDelete(req.params.id);
  res.json({ success: true });
});

module.exports = router; 