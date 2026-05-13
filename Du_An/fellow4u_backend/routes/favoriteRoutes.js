const express = require("express");
const router = express.Router();
const Favorite = require("../models/Favorite");

// Get user's favorites
router.get("/:userId", async (req, res) => {
    try {
        const favorites = await Favorite.find({ userId: req.params.userId });
        res.json(favorites);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Add to favorites
router.post("/", async (req, res) => {
    try {
        const favorite = new Favorite(req.body);
        await favorite.save();
        res.status(201).json(favorite);
    } catch (err) {
        if (err.code === 11000) return res.status(400).json({ message: "Already in favorites" });
        res.status(500).json({ error: err.message });
    }
});

// Remove from favorites
router.delete("/:id", async (req, res) => {
    try {
        await Favorite.findByIdAndDelete(req.params.id);
        res.json({ message: "Removed from favorites" });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
