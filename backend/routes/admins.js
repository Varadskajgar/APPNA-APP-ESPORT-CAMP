const express = require('express');
const router = express.Router();
const Admin = require('../models/Admin');

// Get all admins
router.get('/', async (req, res) => {
  const admins = await Admin.find();
  res.json(admins);
});

// Get a single admin by ID
router.get('/:id', async (req, res) => {
  const admin = await Admin.findById(req.params.id);
  if (!admin) return res.status(404).json({ error: 'Admin not found' });
  res.json(admin);
});

// Create an admin
router.post('/', async (req, res) => {
  const admin = await Admin.create(req.body);
  res.json(admin);
});

// Update an admin
router.put('/:id', async (req, res) => {
  const admin = await Admin.findByIdAndUpdate(req.params.id, req.body, { new: true });
  res.json(admin);
});

// Delete an admin
router.delete('/:id', async (req, res) => {
  await Admin.findByIdAndDelete(req.params.id);
  res.json({ success: true });
});

module.exports = router; 