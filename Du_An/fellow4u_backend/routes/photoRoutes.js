const express = require("express");
const router = express.Router();
const Photo = require("../models/Photo");

// Get photos. If userId provided, filter by user. Otherwise return all (demo).
router.get("/", async (req, res) => {
    try {
        const userId = req.query.userId;
        let photos;
        if (userId) {
            photos = await Photo.find({ userId }).sort({ timestamp: -1 });
        } else {
            photos = await Photo.find().sort({ timestamp: -1 });
        }
        res.json(photos);
    } catch (err) {
        console.error("Photo fetch error:", err);
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") });
    }
});

// Upload new photo
router.post("/", async (req, res) => {
    try {
        const { userId, imageUrl, caption } = req.body;
        const photo = new Photo({ userId, imageUrl, caption });
        await photo.save();
        res.status(201).json(photo);
    } catch (err) {
        console.error("Photo upload error:", err);
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") });
    }
});

module.exports = router;

