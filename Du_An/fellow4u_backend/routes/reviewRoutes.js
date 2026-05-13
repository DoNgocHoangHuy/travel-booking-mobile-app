const express = require("express");
const router = express.Router();
const Review = require("../models/Review");

// Get reviews for a specific target (Tour/Guide/Attraction)
router.get("/:targetId", async (req, res) => {
    try {
        const reviews = await Review.find({ targetId: req.params.targetId })
            .populate("userId", "name avatar")
            .sort({ createdAt: -1 });
        res.json(reviews);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Post a new review
router.post("/", async (req, res) => {
    try {
        const review = new Review(req.body);
        await review.save();
        res.status(201).json(review);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
